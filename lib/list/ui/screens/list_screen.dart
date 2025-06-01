import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobtask/list/ui/controller/list_controller.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final ListController controller = Get.put(ListController());
  @override
  void initState() {
    super.initState();
    controller.getList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List Screen'),
      ),
        body: GetBuilder<ListController>(
          builder: (controller) {
            if (controller.dataList.isEmpty) {
              return Center(
                child: controller.errorMessage != null
                    ? Text(controller.errorMessage!)
                    : CircularProgressIndicator(),
              );
            }

            return ListView.builder(
              itemCount: controller.dataList.length,
              itemBuilder: (context, index) {
                final item = controller.dataList[index];
                return Card(
                  child: ListTile(
                    title: Text(item['title'] ?? ''),
                    subtitle: Text(item['body'] ?? ''),
                  ),
                );
              },
            );
          },
        )

    );
  }
}
