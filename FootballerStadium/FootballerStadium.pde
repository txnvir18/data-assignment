ArrayList<Footballer> footballers = new ArrayList<Footballer>();

int minAge = 100;
int maxAge = 0;

void setup() {
  size(1100, 760);
  smooth();

  Table data = loadTable("footballers.csv", "header");

  if (data == null) {
    println("ERROR: footballers.csv was not found.");
    println("Put the CSV file inside the sketch's data folder.");
    noLoop();
    return;
  }

  for (int i = 0; i < data.getRowCount(); i++) {
    TableRow row = data.getRow(i);

    Footballer player = new Footballer(
      row.getString("Footballer Name"),
      row.getInt("Age"),
      row.getString("Gender"),
      row.getString("Current Team"),
      row.getString("Nationality"),
      row.getString("Playing Position")
    );

    footballers.add(player);
    minAge = min(minAge, player.age);
    maxAge = max(maxAge, player.age);
  }

  println("Footballers loaded: " + footballers.size());
}

void draw() {
  background(18, 25, 35);

  fill(255);
  textAlign(CENTER);
  textSize(30);
  text("PREMIER LEAGUE FOOTBALLER STADIUM", width/2, 45);
  textSize(15);
  fill(190);
  text("An interactive visualisation of 100 footballers", width/2, 72);

  drawPitch();

  for (int i = 0; i < footballers.size(); i++) {
    Footballer player = footballers.get(i);
    int column = i % 10;
    int row = i / 10;
    player.x = map(column, 0, 9, 155, 945);
    player.y = map(row, 0, 9, 190, 590);

    if (maxAge == minAge) {
      player.markerSize = 20;
    } else {
      player.markerSize = map(player.age, minAge, maxAge, 16, 27);
    }
    player.display();
  }

  fill(255);
  textAlign(LEFT);
  textSize(16);
  text("Total footballers: " + footballers.size(), 65, 710);
  textSize(13);
  fill(190);
  text("Hover over a player marker to explore their data", 65, 735);

  drawLegend();

  for (Footballer player : footballers) {
    if (dist(mouseX, mouseY, player.x, player.y) < player.markerSize/2 + 5) {
      player.showInformation();
      break;
    }
  }
}

void drawPitch() {
  noStroke();
  fill(35, 115, 70);
  rect(65, 110, 970, 555, 20);

  noFill();
  stroke(220, 245, 220);
  strokeWeight(2);
  rect(85, 130, 930, 515);
  line(550, 130, 550, 645);
  ellipse(550, 387, 125, 125);
  rect(85, 255, 130, 265);
  rect(885, 255, 130, 265);

  fill(255);
  noStroke();
  ellipse(550, 387, 7, 7);
}

void drawLegend() {
  textAlign(LEFT);
  textSize(13);
  fill(255);
  text("POSITION KEY:", 790, 695);

  fill(255, 210, 50);
  ellipse(800, 720, 12, 12);
  fill(255);
  text("Goalkeeper", 812, 725);

  fill(60, 170, 255);
  ellipse(900, 720, 12, 12);
  fill(255);
  text("Defender", 912, 725);

  fill(255, 100, 100);
  ellipse(800, 740, 12, 12);
  fill(255);
  text("Midfielder", 812, 745);

  fill(190, 100, 255);
  ellipse(900, 740, 12, 12);
  fill(255);
  text("Forward", 912, 745);
}

class Footballer {
  String name;
  int age;
  String gender;
  String team;
  String nationality;
  String position;
  float x, y;
  float markerSize;

  Footballer(String n, int a, String g, String t, String nat, String pos) {
    name = n;
    age = a;
    gender = g;
    team = t;
    nationality = nat;
    position = pos;
  }

  int getPositionColour() {
    if (position.toLowerCase().contains("goalkeeper")) {
      return color(255, 210, 50);
    } else if (position.toLowerCase().contains("defender")) {
      return color(60, 170, 255);
    } else if (position.toLowerCase().contains("midfielder")) {
      return color(255, 100, 100);
    } else {
      return color(190, 100, 255);
    }
  }

  void display() {
    fill(getPositionColour());
    stroke(255);
    strokeWeight(1.5);
    ellipse(x, y, markerSize, markerSize);
  }

  void showInformation() {
    float boxX = constrain(mouseX + 18, 10, width - 255);
    float boxY = constrain(mouseY + 18, 10, height - 140);

    noStroke();
    fill(10, 18, 28, 245);
    rect(boxX, boxY, 245, 125, 10);

    fill(255);
    textAlign(LEFT);
    textSize(15);
    text(name, boxX + 12, boxY + 22);
    textSize(12);
    text("Age: " + age, boxX + 12, boxY + 44);
    text("Gender: " + gender, boxX + 12, boxY + 61);
    text("Team: " + team, boxX + 12, boxY + 78);
    text("Nationality: " + nationality, boxX + 12, boxY + 95);
    text("Position: " + position, boxX + 12, boxY + 112);
  }
}
