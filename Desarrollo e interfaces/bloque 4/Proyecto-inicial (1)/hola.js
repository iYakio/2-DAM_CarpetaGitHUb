const nombre = "Max";
console.log(`Hola, $(nombre), Esto lo ejecuta Node $(process.version)`);

for (let i = 1; i <=3; i++){
    console.log(`Pieza ${i} montada`);
}

// En Node no hay página: ni document ni window
console.log("¿Hay document?", typeof document);