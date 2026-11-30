boolean win() {
  println("Start: " + frameCount);
  //Laver en ny kø
  Queue<Integer> queue = new LinkedList<Integer>();

  queue.add(startCountry);

  while (!queue.isEmpty()) {

    int now = queue.poll();

    for (int neighbor : countryInts[now]) {
      if (neighbor == goalCountry) {
        println(millis());
        return true;
      }

      for (int searched : searchedCountryIndexes) {
        if (searched == neighbor) {
          queue.add(searched);
        }
      }
    }
  }

  println(millis());
  println("Slut: " + frameCount);
  return false;
}
