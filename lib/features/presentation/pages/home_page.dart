import 'package:bloc_equatable_api/features/presentation/bloc/sample_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SampleBloc, SampleState>(
      builder: (context, state) {
        print(state);
        print("i am refreshing");
        // loading state
        if (state is SampleLoading) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        // loaded state
        if (state is SampleLoaded) {
          return Scaffold(
            body: RefreshIndicator(
              onRefresh: () async {
                context.read<SampleBloc>().add(RefreshQuotes());
              },
              child: ListView.builder(
                itemCount: state.quotes.length,
                itemBuilder:
                    (context, index) => ListTile(
                      leading: Text(state.quotes[index].id.toString()),
                      title: Text(state.quotes[index].quote.toString()),
                      subtitle: Text(state.quotes[index].author.toString()),
                    ),
              ),
            ),
          );
        }

        return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              context.read<SampleBloc>().add(FetchQuotes());
            },
          ),
          body: Center(child: Text("no Data")),
        );
      },
      listener: (context, state) {
        if (state is SampleError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
    );
  }
}