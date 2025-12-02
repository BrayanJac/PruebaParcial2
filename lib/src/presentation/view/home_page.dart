import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/person_viewmodel.dart';
import 'person_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String genderFilter = "All";
  String searchName = "";
  int currentPage = 0;
  final int itemsPerPage = 6;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f4f4),
      appBar: AppBar(
        title: const Text("People Explorer"),
        backgroundColor: Colors.deepPurple,
      ),

      body: Consumer<PersonViewmodel>(
        builder: (_, vm, __) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Filtrado por género y nombre
          final filteredPeople = vm.people.where((p) {
            // Filtro género
            if (genderFilter != "All" && 
                p.gender.toLowerCase() != genderFilter.toLowerCase()) {
              return false;
            }
            
            // Filtro nombre (búsqueda dinámica)
            if (searchName.isNotEmpty && 
                !p.name.toLowerCase().contains(searchName.toLowerCase())) {
              return false;
            }
            
            return true;
          }).toList();

          // Cálculo de paginación
          final totalPages = (filteredPeople.length / itemsPerPage).ceil();
          final startIndex = currentPage * itemsPerPage;
          final endIndex = (startIndex + itemsPerPage).clamp(0, filteredPeople.length);
          final paginatedPeople = filteredPeople.sublist(startIndex, endIndex);

          return Column(
            children: [
              // -------------------------------
              // FILTROS
              // -------------------------------
              Container(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    // Búsqueda por nombre
                    TextField(
                      onChanged: (value) {
                        setState(() {
                          searchName = value;
                          currentPage = 0; // Reset página
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Search by name...",
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text("Gender:", style: TextStyle(fontSize: 14)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: DropdownButton<String>(
                            value: genderFilter,
                            isExpanded: true,
                            dropdownColor: Colors.white,
                            items: const [
                              DropdownMenuItem(value: "All", child: Text("All")),
                              DropdownMenuItem(value: "Male", child: Text("Male")),
                              DropdownMenuItem(value: "Female", child: Text("Female")),
                            ],
                            onChanged: (value) {
                              setState(() {
                                genderFilter = value!;
                                currentPage = 0;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Mostrar cantidad de resultados
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  "Showing ${paginatedPeople.length} of ${filteredPeople.length} results",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),

              // -------------------------------
              // GRIDVIEW
              // -------------------------------
              Expanded(
                child: paginatedPeople.isEmpty
                    ? const Center(
                        child: Text("No results found"),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.78,
                        ),
                        itemCount: paginatedPeople.length,
                        itemBuilder: (_, i) {
                          final p = paginatedPeople[i];

                          return GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PersonDetailPage(p),
                              ),
                            ),
                            child: Card(
                              color: Colors.white,
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              shadowColor: Colors.deepPurple.withOpacity(0.3),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 30,
                                      backgroundColor: Colors.deepPurple.shade200,
                                      child: Text(
                                        p.name[0],
                                        style: const TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      p.name,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 8),
                                    Text("Age: ${p.age}",
                                        style: const TextStyle(fontSize: 14)),
                                    Text("Gender: ${p.gender}",
                                        style: const TextStyle(fontSize: 14)),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),

              // -------------------------------
              // CONTROLES DE PAGINACIÓN
              // -------------------------------
              Container(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(
                      onPressed: currentPage > 0
                          ? () => setState(() => currentPage--)
                          : null,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text("Previous"),
                    ),
                    Text(
                      "Page ${currentPage + 1} of ${totalPages > 0 ? totalPages : 1}",
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    ElevatedButton.icon(
                      onPressed: currentPage < totalPages - 1
                          ? () => setState(() => currentPage++)
                          : null,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text("Next"),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
