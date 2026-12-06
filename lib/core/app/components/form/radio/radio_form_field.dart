import 'package:fff_app/core/app/components/form/radio/radio_field.dart';
import 'package:material_ui/material_ui.dart';

export 'radio_field.dart';

class RadioFormField<T> extends FormField<T> {
  RadioFormField({
    super.key,
    super.validator,
    super.initialValue,
    required List<RadioValue<T>> values,
  }) : super(
         builder: (field) => RadioField(
           groupValue: field.value,
           onChanged: (value) => field.didChange(value),
           values: values,
           errorText: field.errorText,
         ),
       );
}
