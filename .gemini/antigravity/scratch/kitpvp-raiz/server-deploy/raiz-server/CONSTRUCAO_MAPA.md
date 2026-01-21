# 🏗️ Script de Construção: Complexo de Minas

Como você queria um mapa "do zero" e "show de bola", preparei esta sequência de comandos do **WorldEdit** para você construir um corredor central com 5 minas laterais temáticas.

### 📍 Preparação
1. Vá até o mundo **minas**.
2. Escolha um local limpo e digite `//pos1` e `//pos2` no mesmo bloco para resetar sua seleção.

### 🧱 1. O Corredor Central (Base)
Este comando criará o túnel principal de acesso às minas.
```sql
//cyl 43,98,109 5 50
//hollow
```
*(Use blocos como Pedra, Tijolos e Andesito para dar o tom medieval/industrial)*

---

### 🔨 2. As Salas das Minas (A até E)
Repita este processo para cada sala, afastando-se 15 blocos entre cada uma.

#### Mina A (Iniciante - Terra/Pedra)
- **/warp minaA**
- `//hcyl stone,dirt 10 12` (Cria uma cúpula para a mina)
- `//fill stone 10 10` (Preenche o chão com pedra para o plugin de reset)

#### Mina B (Carvão)
- **/warp minaB**
- `//hcyl stone,coal_ore 10 12`
- `//fill stone,coal_ore 10 10`

---

### 🎨 3. Design dos Portões (O "WOW")
Use estes materiais para os portais de entrada:
- **Mina A**: Troncos de Madeira Bruta + Folhas.
- **Mina B**: Pedregulho Musgoso + Grades de Ferro.
- **Mina C**: Tijolos de Pedra + Lajes de Andesito.

---

### 💡 Dicas de Decoração
1.  **Hologramas**: Coloque um holograma em cima de cada entrada: `/hd create Mina_A &a&lMINA A &7(Rank I)`.
2.  **NPCs**: Coloque um "Minerador" na entrada de cada mina: `/npc create &eMineradorA --type villager`.
3.  **Iluminação**: Use Tochas de Redstone misturadas com normais para um ar mais "industrial".

> [!TIP]
> **Automação**: Se você quiser, posso preparar um arquivo de configuração para o plugin `Mines-System` já com as coordenadas de cada sala que criarmos.
