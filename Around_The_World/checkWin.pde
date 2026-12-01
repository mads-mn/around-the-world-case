boolean win() {
  //Laver en ny kø
  Queue<Integer> queue = new LinkedList<Integer>();
  ArrayList<Integer> visited = new ArrayList<Integer>();

  // Tilføjer startlandet til køen og til listen med besøgte lande
  queue.add(startCountry);
  visited.add(startCountry);

  // Kører løkken indtil køen er tom
  while (!queue.isEmpty()) {

    // Det sidste element tages fra køen
    int now = queue.poll();

    // Checker for alle naboer
    for (int neighbor : countryInts[now]) {

      // Hvis en nabo er mållandet har man vundet
      if (neighbor == goalCountry) {
        return true;
      }

      // Hvis naboen er søgt på og ikke er besøgt endnu i BFS'en tilføjes den til køen
      if (searchedCountryIndexes.contains(neighbor) && !visited.contains(neighbor)) {
        queue.add(neighbor);
        visited.add(neighbor);
      }
    }
  }

  // Hvis køen er tømt og mållandet ikke er fundet, har man ikke vundet endnu
  return false;
}
