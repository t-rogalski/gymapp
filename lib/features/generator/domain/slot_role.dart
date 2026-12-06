import 'package:freezed_annotation/freezed_annotation.dart';

/// Role of a generated slot in its session (backend `role`). Values a newer
/// backend may add fall back to [SlotRole.unknown].
@JsonEnum()
enum SlotRole { primary, secondary, accessory, unknown }
