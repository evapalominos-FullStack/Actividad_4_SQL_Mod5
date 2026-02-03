DROP TABLE IF EXISTS finanzas_personales;

CREATE TABLE finanzas_personales

1. A quién(es) le debe más dinero y cuánto
SELECT nombre, le_debo
FROM mi_esquema.finanzas_personales
WHERE le_debo = (SELECT MAX(le_debo) FROM mi_esquema.finanzas_personales) 

2. Quién(es) le debe más dinero a ud. y cuánto
SELECT nombre, me_adeudan
FROM mi_esquema.finanzas_personales
WHERE me_adeudan = (SELECT MAX(me_adeudan) FROM mi_esquema.finanzas_personales) 

3. Cuánto dinero debe en total
SELECT SUM(le_debo) AS total FROM mi_esquema.finanzas_personales;

4. Cuánto dinero debe en promedio.
SELECT AVG(le_debo) AS total FROM mi_esquema.finanzas_personales;

5. Suponiendo que no puede pagar más de una cuota al mes. ¿Cuántos
meses demoraría en saldar su deuda?
SELECT SUM(cuotas_pagar) AS total FROM mi_esquema.finanzas_personales;

6. Suponga que logra cobrar todo lo que le deben en un mismo día y
decide usar todo eso para pagar lo que se pueda de su deuda.
o ¿A cuánto ascendería su nueva deuda reducida?
SELECT SUM(le_debo) - SUM(me_adeudan)AS total FROM mi_esquema.finanzas_personales;

o ¿Cuánto tendría que pagar mensualmente para pagar todo lo que resta en las cuotas ya acordadas?
SELECT (SUM(le_debo::decimal) - SUM(me_adeudan))/SUM(cuotas_pagar) AS total FROM mi_esquema.finanzas_personales;

7. Insertar un nuevo registro en la tabla.
INSERT INTO mi_esquema.finanzas_personales (nombre, me_adeudan, cuotas_cobrar, le_debo, cuotas_pagar)
VALUES ('pareja', 0, 0, 50000, 1);

8. Con este cambio empezó a temblar realmente tu situación
económica y lo primero que quisiera averiguar es ¿De cuánto será la
cuota a pagar este mes?
SELECT SUM(le_debo::decimal) /SUM(cuotas_pagar) AS total FROM mi_esquema.finanzas_personales;

9. Realizar el update en la tabla.
UPDATE mi_esquema.finanzas_personales
SET cuotas_pagar = 13
WHERE nombre = 'almacén esquina';

10.Ahora que realizaste este pequeño (pero importante) ajuste ¿De cuánto será la cuota a pagar este mes?
SELECT SUM(le_debo::decimal) /SUM(cuotas_pagar) AS total FROM mi_esquema.finanzas_personales;