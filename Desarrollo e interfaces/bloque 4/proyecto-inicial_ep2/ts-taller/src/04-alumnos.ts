// Ejercicio 2 · Inicio · Arrays, objetos e interfaces
// Ejecutar: node src/04-alumnos.ts      Revisar los tipos: npm run check
// El lunes 14/12 seguiremos con este fichero: filter, map y desestructuración.

console.log("── Ejercicio 2 · Inicio ──");

// RETO 10 · Completa la interfaz Alumno: añade edad (number), curso (string)
//   y notas, un array de números OPCIONAL (con ?).
//   Después ejecuta npm run check: ¿por qué Ana ya no encaja en el molde?
interface Alumno {
  id: number;
  nombre: string;
  edad: number;
  curso: string;
  notas?: string[];
}

// RETO 11 · Completa el array: cuatro alumnos, dos con notas y dos sin ellas.
const alumnos: Alumno[] = [
  { id: 1, nombre: "Ana", edad: 20, curso: "Griffindor"},
  { id: 2, nombre: "Manuel", edad: 24, curso: "Hufflepuff", notas: ["9"]},
  { id: 3, nombre: "María", edad: 21, curso: "Slytherin"},
  { id: 4, nombre: "Rouz", edad: 25, curso: "Ravenclaw", notas: ["8"]}
];

// RETO 12 · Añade un quinto alumno con push y escribe cuántos hay: «Hay 5 alumnos»
alumnos.push({ id: 5, nombre: "Mckyntire", edad: 23, curso: "Hufflepuff"});
console.log(`Hay ${alumnos.length} alumnos`);

// RETO 13 · Con for...of, escribe por cada alumno: «El alumno Ana tiene 20 años (DAM)»
for (const alumno of alumnos){
  console.log(`El alumno ${alumno.nombre} tiene ${alumno.edad} años, está en un curso en ${alumno.curso} `);
}

// RETO 14 · Con otro for...of, escribe «Ana: 3 notas» o «Luis: sin notas».
//   Antes, prueba a escribir alumno.notas.length sin comprobar nada y ejecuta npm run check.



// EXTRA · Función flecha media(notas: number[]): number que sume con un for...of.
//   Escribe «Media de Ana: 8.17» (pista: .toFixed(2)), solo de los alumnos que tienen notas.
