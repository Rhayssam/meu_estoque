import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class EmptyProducListCard extends StatelessWidget {
  const EmptyProducListCard({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.all(
          Radius.circular(25),
        ),
      ),
      width: double.infinity,
      child: Column(
        spacing: 15,
        children: [
          Icon(
            Icons.toys,
            size: 70,
            color: theme.colorScheme.primary,
          ),
          Text(
            'Cadastre seus produtos',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Cadastre um novo produto no aplicativo para poder acessar sua lista de produtos cadastrados.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onTertiaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
