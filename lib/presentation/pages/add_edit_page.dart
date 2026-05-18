import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/book_model.dart';
import '../bloc/book_bloc.dart';
import '../bloc/book_event.dart';
import '../bloc/book_state.dart';
import '../../core/theme/app_theme.dart';

class AddEditPage extends StatefulWidget {
  final BookModel book;

  const AddEditPage({super.key, required this.book});

  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
  late TextEditingController _noteController;
  int _charCount = 0;
  final int _maxChars = 500;

  @override
  void initState() {
    super.initState();
    _noteController =
        TextEditingController(text: widget.book.myNote ?? '');
    _charCount = _noteController.text.length;
    _noteController.addListener(() {
      setState(() => _charCount = _noteController.text.length);
    });
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    if (_noteController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please write a note first'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    context.read<BookBloc>().add(
          UpdateBookNote(widget.book.id, _noteController.text.trim()),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BookBloc, BookState>(
      listener: (context, state) {
        if (state is BookActionSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          );
          Navigator.pop(context);
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('Edit Note'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            BlocBuilder<BookBloc, BookState>(
              builder: (context, state) {
                return TextButton(
                  onPressed: state is BookLoading ? null : _save,
                  child: state is BookLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: AppColors.amber,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Save',
                          style: TextStyle(
                            color: AppColors.amber,
                            fontFamily: 'Georgia',
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                );
              },
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBookPreview(),
              const SizedBox(height: 32),
              _buildNoteLabel(),
              const SizedBox(height: 14),
              _buildNoteField(),
              const SizedBox(height: 12),
              _buildCharCounter(),
              const SizedBox(height: 32),
              _buildTips(),
              const SizedBox(height: 32),
              _buildSaveButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBookPreview() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 68,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.amber.withOpacity(0.3)),
            ),
            child: const Icon(Icons.menu_book_rounded,
                color: AppColors.amber, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.book.title,
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  widget.book.author,
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 13,
                    color: AppColors.amber,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                if (widget.book.year != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    widget.book.year!,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textMuted),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteLabel() {
    return const Row(
      children: [
        Icon(Icons.edit_note_rounded, size: 20, color: AppColors.amber),
        SizedBox(width: 8),
        Text(
          'Your Note',
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildNoteField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.amber.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: _noteController,
        maxLines: 10,
        maxLength: _maxChars,
        style: const TextStyle(
          fontFamily: 'Georgia',
          fontSize: 15,
          color: AppColors.textPrimary,
          height: 1.7,
        ),
        decoration: InputDecoration(
          hintText:
              'Write your thoughts, favorite quotes, or a personal review...',
          hintStyle: const TextStyle(
            fontFamily: 'Georgia',
            color: AppColors.textMuted,
            fontStyle: FontStyle.italic,
            fontSize: 14,
          ),
          filled: true,
          fillColor: AppColors.surfaceLight,
          counterText: '',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide:
                const BorderSide(color: AppColors.amber, width: 1.5),
          ),
          contentPadding: const EdgeInsets.all(20),
        ),
      ),
    );
  }

  Widget _buildCharCounter() {
    final isNearLimit = _charCount > _maxChars * 0.8;
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        '$_charCount / $_maxChars',
        style: TextStyle(
          fontSize: 12,
          color: isNearLimit ? AppColors.error : AppColors.textMuted,
        ),
      ),
    );
  }

  Widget _buildTips() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.amber.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.amber.withOpacity(0.15)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline_rounded,
                  size: 15, color: AppColors.amber),
              SizedBox(width: 8),
              Text(
                'Note ideas',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.amberLight,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          _TipItem('Your favorite quote from the book'),
          _TipItem('What you felt after reading it'),
          _TipItem('Who you would recommend it to'),
          _TipItem('A rating out of 10'),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _save,
        icon: const Icon(Icons.save_rounded, size: 20),
        label: const Text('Save Note'),
      ),
    );
  }
}

class _TipItem extends StatelessWidget {
  final String text;
  const _TipItem(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          const Text('·  ',
              style: TextStyle(color: AppColors.amber, fontSize: 16)),
          Text(
            text,
            style: const TextStyle(
              fontFamily: 'Georgia',
              fontSize: 13,
              color: AppColors.textSecondary,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
