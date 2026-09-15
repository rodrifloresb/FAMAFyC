
hacker : entender como funciona algo y encontrarle otro proposito al esperado.

CTF : Capture The Flags.
- Ataque & defensa.
- Maquinas.
-  Jeopardy : serie de desafios (Web, Rev, pwn, pentest).

**Ctftime**  → calendario de todos los CTFs.

picoctf. Overthewire  → Donde se aranca. 
hackthebox  


**CTF de la clase.**

[Challenges](https://208-113-208-13.sslip.io/challenges)

Forma de las flags en general : FaMAF{alg0_p0r_ac4}

### Legado:

chmod  +x legado , strings legado > out.in , y luego filtrar out.in buscando “famaf”.

## Sin backup: 
extraer del dump.c y aplicar proceso inverso.

```python
target = "EcH=AuD)Tdk%b%gSa!gi"

flag = ""

  

for i, char in enumerate(target):

     # Aplicamos la operación inversa: XOR 3 y luego sumamos el índice

     original_char = chr((ord(char) ^ 3) + i)

     flag += original_char

  

print("La contraseña es:", flag)
```

## Beacon:
En el .js se encontraba la apikey que al decodificar el hash conseguias el flag.

## InvoiceHub: 
accedias y cambiando el numero del endpoint /1 conseguias la flag.


