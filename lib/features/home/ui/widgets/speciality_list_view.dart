import 'package:doc_app/features/home/logic/home_cubit.dart';
import 'package:doc_app/features/home/ui/widgets/speciality_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/specializations_response_model.dart';

class SpecialityListView extends StatefulWidget {
  const SpecialityListView({super.key, required this.specializationsDataList});

  final List<SpecializationsData?> specializationsDataList;

  @override
  State<SpecialityListView> createState() => _SpecialityListViewState();
}

class _SpecialityListViewState extends State<SpecialityListView> {
  int specialitySelectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.specializationsDataList.length,
        itemBuilder:
            (context, index) => InkWell(
              onTap: () {
                setState(() {
                  specialitySelectedIndex = index;
                });

                context.read<HomeCubit>().getDoctorList(
                  specializationId: widget.specializationsDataList[index]!.id,
                );
              },
              child: SpecialityListViewItem(
                specializationsData: widget.specializationsDataList[index],
                itemIndex: index,
                selectedIndex : specialitySelectedIndex,
              ),
            ),
      ),
    );
  }
}
