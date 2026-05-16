void main(List<String> args) {
  List<String> members = ["An", "Thái", "Bảo", "Phương", "Vy"];
  List<String> results = [];
  for (String member in members) {
    if (member.length > 3) {
      results.add("Vị trí ${members.indexOf(member)}: ${member}");
    }
  }
  for (String result in results) {
    print(result);
  }
}