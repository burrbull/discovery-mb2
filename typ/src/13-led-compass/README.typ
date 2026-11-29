#import "../../config.typ": *

#h1((
  en: [LED compass],
  ru: [LED-компас],
))
<led-compass>

#tr(
en: [
  In this section, we'll implement a compass using the LEDs on the MB2.
  Like proper compasses, our LED compass must point north somehow. It will
  do that by turning on one of its outer LEDs; the LED turned on should
  point towards north.
],
ru: [
  В этом разделе мы реализуем компас на светодиодах MB2. Как и настоящие
  компасы, наш LED-компас должен каким-то образом показывать север. Для
  этого он будет зажигать один из внешних светодиодов; зажжённый светодиод
  должен указывать на север.
])

#tr(
en: [
  Magnetic fields have both a _magnitude_, measured in Gauss or
  Teslas, and a _direction_. The magnetometer on the MB2 measures
  both the magnitude and the direction of an external magnetic field, but
  it reports back the _decomposition_ of said field along _its axes_.
],
ru: [
  У магнитного поля есть и _величина_, измеряемая в гауссах или
  теслах, и _направление_. Магнитометр MB2 измеряет и величину, и
  направление внешнего магнитного поля, но возвращает _разложение_
  этого поля по _его осям_.
])

#tr(
en: [
  The magnetometer has three axes associated with it. When the board is
  held flat with the LEDs facing upward and the logo facing forward, the X
  and Y axes span the plane that is the floor. The X axis points to the
  left edge of the board. The Y axis points to the bottom (card connector)
  edge of the board. The Z axis points "into the floor", so downwards:
  "upside down" since the chip is mounted on the back. This is a
  "right-handed" coordinate system. It's all a bit confusing, since the
  reported field strengths are components of the magnetic field vector.
],
ru: [
  У магнитометра три связанные с ним оси. Когда плата лежит плоско,
  светодиодами вверх, а логотипом вперёд, оси X и Y задают плоскость пола.
  Ось X указывает на левый край платы. Ось Y указывает на нижний край
  платы (с разъёмом для карты). Ось Z направлена «в пол», то есть вниз:
  «вверх ногами», ведь чип установлен на обратной стороне. Это система
  координат «правой руки». Всё это немного запутано, потому что
  возвращаемые значения напряжённости поля --- это компоненты вектора
  магнитного поля.
])

#let (src, alt) = (
  "../assets/mb2-axes.svg",
  ts(
    en: "MB2 Axes",
    ru: "Оси MB2",
  )
)
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    width: 500,
  )
} else {
  figure(
    image(
      src,
      width: 28.4em,
    ),
    caption: alt,
  )
}

#tr(
en: [
  You should already be able to write a program that continuously prints
  the magnetometer data on the RTT console from the
  #link(<i2c>)[I2C chapter]. After you write that program
  (`examples/show-mag.rs`), locate where north is at your current
  location. Then line up your MB2 with that direction and observe how the
  sensor's X and Y measurements look.
],
ru: [
  Вы уже должны уметь написать программу, которая непрерывно выводит
  данные магнитометра в консоль RTT, --- см.
  #link(<i2c>)[главу про I2C]. Напишите такую программу
  (`examples/show-mag.rs`), определите, где находится север в вашем месте,
  затем выровняйте MB2 по этому направлению и посмотрите, какие значения X
  и Y выдаёт датчик.
])

#tr(
en: [
  Now rotate the board 90 degrees while keeping it parallel to the ground.
  What X, Y and Z values do you see this time? Then rotate it 90 degrees
  again. What values do you see?
],
ru: [
  Теперь поверните плату на 90 градусов, оставляя её параллельно земле.
  Какие значения X, Y и Z вы видите на этот раз? Затем поверните её ещё на
  90 градусов. Какие значения теперь?
])

#quote(block: true)[
#tr(
en: [
  *NOTE* Of the two MB2s I have handy at the time of this writing,
  one of them seems to have a somewhat broken magnetometer: the Z-axis is
  unusably offset. The manufacturer has a self-test process for detecting
  this and a calibration process for mitigating this kind of "hard iron"
  fault, which is usually the result of exposing the MB2 to a strong
  magnetic field at some point. However, the `lsm303agr` crate currently
  doesn't support either of these, and it seems like a lot for an
  introductory guide to embedded systems. If you have only one MB2 and it
  doesn't seem to be working, you may just want to skip to the
  #link(<punch-o-meter>)[next chapter]. Cheap hardware:
  whatcha gonna do?
],
ru: [
  *ПРИМЕЧАНИЕ* Из двух MB2, которые у меня были под рукой на момент
  написания, один, похоже, имеет немного сломанный магнитометр: ось Z
  смещена так, что ею невозможно пользоваться. У производителя есть
  процедура самопроверки для обнаружения такой неисправности и процедура
  калибровки для её компенсации --- это так называемая «жёсткая» магнитная
  погрешность (hard iron), которая обычно возникает, если MB2 однажды
  оказался в сильном магнитном поле. Однако крейт `lsm303agr` пока не
  поддерживает ни одну из этих процедур, да и для вводного руководства по
  встраиваемым системам это слишком много. Если у вас только один MB2 и
  он, кажется, не работает, можно просто перейти к
  #link(<punch-o-meter>)[следующей главе]. Дешёвое
  оборудование --- что поделаешь?
])
]

#let ln_noaa = link("https://www.ngdc.noaa.gov/geomag/calculators/mobileDeclination.shtml")
#let url_bgs = "http://www.geomag.bgs.ac.uk/data_service/models_compass/wmm_calc.html"
#tr(
en: [
  The Earth's magnetic north is a fickle thing: it differs from true north
  in most places on Earth, sometimes substantially. It can point down into
  the ground quite a bit. It changes over time. Without allowing for all
  this, you won't get a very accurate compass even if your MB2
  magnetometer is perfect (it's not). This US NOAA calculator #ln_noaa
  can be visited on your mobile device to get a good estimate of true
  north as well as magnetic north; you can give this UK BGS
  #link(url_bgs)[calculator]
  your latitude, longitude and altitude to get both declination and
  inclination. At my location the "declination" (difference between true
  and magnetic north) is about 15°; the "inclination" is an astonishing
  67° down into the ground.
],
ru: [
  Магнитный север Земли --- капризная вещь: в большинстве мест на Земле он
  отличается от географического севера, иногда довольно сильно.
  Он может заметно «уходить» в землю. И он со временем меняется.
  Не учитывая всё это, вы не получите очень точный компас, даже если
  магнитометр в вашем MB2 идеален (а он не идеален).
  С помощью калькулятора NOAA (США) #ln_noaa на мобильном устройстве можно
  получить хорошую оценку географического и магнитного севера;
  а в британском #link(url_bgs)[калькуляторе BGS]
  можно указать широту, долготу и высоту, чтобы получить и склонение, и
  наклонение. В моём месте «склонение» (разница между географическим и
  магнитным севером) составляет около 15°; «наклонение» --- поразительные
  67° вниз, в землю.
])

#quote(block: true)[
#tr(
en: [
  *NOTE* The LSM303AGR magnetometer is not a particularly accurate
  device out-of-the box. The manufacturer recommends a fancy calibration
  procedure for finding adjustments to the magnetometer readings. You can
  find further information, a sample calibration implementation and some
  fancier compass graphics in #link(<mag-calibration>)[appendix 3]: since
  we're doing something fairly basic with the magnetometer we won't worry
  about it in this chapter.
],
ru: [
  *ПРИМЕЧАНИЕ* Магнитометр LSM303AGR сам по себе не слишком точен.
  Производитель рекомендует сложную процедуру калибровки для поиска
  поправок к показаниям магнитометра. Подробнее, пример реализации
  калибровки и более красивую графику компаса можно найти в
  #link(<mag-calibration>)[приложении 3]:
  поскольку мы делаем с магнитометром довольно простые вещи, в этой главе
  им заниматься не будем.
])
]
