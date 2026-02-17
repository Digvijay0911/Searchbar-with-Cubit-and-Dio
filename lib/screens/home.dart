import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:searchbar_demo/common/AppColors.dart';
import 'package:searchbar_demo/common/widgets/animSearchBar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:searchbar_demo/logic/cubit/postData/post_data_cubit.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // --------------------------------------------------------------------------
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostDataCubit>().fetchPosts();
    });
  }

  // --------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.bgColor,

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: AnimSearchBar(
              width: 390,
              height: 50,
              textController: searchController,
              searchBarOpen: (int value) {
                log("Search bar state: $value");
              },
              onSuffixTap: () {},
              onSubmitted: (String data) {
                log("Search query: $data");
                final query = data.trim();
                if (query.isEmpty) {
                  context.read<PostDataCubit>().fetchPosts();
                  return;
                }

                final id = int.tryParse(query);
                if (id != null) {
                  context.read<PostDataCubit>().fetchPosts(id);
                } else {
                  context.read<PostDataCubit>().fetchPosts();
                }
              },
              helpText: "Search",
              color: Colors.white,
              textFieldColor: Colors.white,
              textFieldIconColor: Colors.black,
              autoFocus: false,
              boxShadow: true,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          BlocBuilder<PostDataCubit, PostDataState>(
            builder: (context, state) {
              if (state is PostDataLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.black),
                );
              }

              if (state is PostDataError) {
                return Center(child: Text(state.message.toString()));
              }

              if (state is PostDataLoadedForPosts) {
                return Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                    itemCount: state.posts.length,
                    itemBuilder: (context, index) {
                      final post = state.posts[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          color: Colors.blue,
                          child: ListTile(
                            leading: const Icon(Icons.album),
                            title: Text(post.title ?? ''),
                            subtitle: Text(post.body ?? ''),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }

              if (state is PostDataLoadedForPost) {
                final post = state.post;
                return Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          color: Colors.blue,
                          child: ListTile(
                            leading: const Icon(Icons.album),
                            title: Text(post.title ?? ''),
                            subtitle: Text(post.body ?? ''),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return Container();
            },
          ),
        ],
      ),
    );
  }
}
