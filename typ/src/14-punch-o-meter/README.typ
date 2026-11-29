#import "../../config.typ": *

#h1((
  en: [Punch-o-meter],
  ru: [Измеритель удара],
))
<punch-o-meter>

#tr(
en: [
  In this section we'll be playing with the accelerometer that's in the
  board.
],
ru: [
  В этом разделе мы поиграем с акселерометром, который есть на плате.
])

#tr(
en: [
  What are we building this time? A punch-o-meter! We'll be measuring the
  power of your jabs. Well, actually the maximum acceleration that you can
  reach because acceleration is what accelerometers measure. Strength and
  acceleration are proportional though so it's a good approximation.
],
ru: [
  Что будем строить на этот раз? Измеритель удара! Мы будем измерять силу
  ваших ударов. Точнее, максимальное ускорение, которого вы можете
  достичь, потому что акселерометры измеряют именно ускорение. Однако сила
  и ускорение пропорциональны, так что это хорошее приближение.
])

#tr(
en: [
  As we already know from previous chapters the accelerometer is built
  inside the LSM303AGR package. Just like the magnetometer, it is
  accessible using the I2C bus. The accelerometer also has the same
  coordinate system as the magnetometer.
],
ru: [
  Как мы уже знаем из предыдущих глав, акселерометр встроен в корпус
  LSM303AGR. Как и магнитометр, он доступен по шине I2C. У акселерометра
  та же система координат, что и у магнитометра.
])
