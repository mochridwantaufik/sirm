/*
 Navicat MySQL Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 50733 (5.7.33)
 Source Host           : localhost:3306
 Source Schema         : sirm

 Target Server Type    : MySQL
 Target Server Version : 50733 (5.7.33)
 File Encoding         : 65001

 Date: 05/12/2022 22:54:56
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for activity_log
-- ----------------------------
DROP TABLE IF EXISTS `activity_log`;
CREATE TABLE `activity_log`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `log_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `event` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `subject_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `causer_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `causer_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `properties` json NULL,
  `batch_uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `subject`(`subject_type`, `subject_id`) USING BTREE,
  INDEX `causer`(`causer_type`, `causer_id`) USING BTREE,
  INDEX `activity_log_log_name_index`(`log_name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of activity_log
-- ----------------------------
INSERT INTO `activity_log` VALUES (1, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 8, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 1, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": null, \"pasien_id\": 1, \"created_at\": \"2022-12-02T07:53:22.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-02T07:53:22.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-02 14:53:22\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-02 14:53:22', '2022-12-02 14:53:22');
INSERT INTO `activity_log` VALUES (2, 'default', 'updated', 'App\\Models\\Kunjungan', 'updated', 8, 'App\\Models\\Operator', 7, '{\"old\": {\"updated_at\": \"2022-12-02T07:53:22.000000Z\", \"pemeriksaan_at\": null, \"pemeriksaan_suhu\": null, \"pemeriksaan_tensi\": null, \"pemeriksaan_penunjang\": null, \"pemeriksaan_pernafasan\": null, \"pemeriksaan_tekanan_darah\": null}, \"attributes\": {\"updated_at\": \"2022-12-02T07:54:56.000000Z\", \"pemeriksaan_at\": \"2022-12-02 14:54:56\", \"pemeriksaan_suhu\": 1, \"pemeriksaan_tensi\": 1, \"pemeriksaan_penunjang\": \"test\", \"pemeriksaan_pernafasan\": 1, \"pemeriksaan_tekanan_darah\": \"1\"}}', NULL, '2022-12-02 14:54:56', '2022-12-02 14:54:56');
INSERT INTO `activity_log` VALUES (3, 'default', 'updated', 'App\\Models\\Kunjungan', 'updated', 8, 'App\\Models\\Operator', 11, '{\"old\": {\"hamil\": null, \"alergi\": null, \"menyusui\": null, \"updated_at\": \"2022-12-02T07:54:56.000000Z\"}, \"attributes\": {\"hamil\": 0, \"alergi\": 0, \"menyusui\": 0, \"updated_at\": \"2022-12-02T07:58:32.000000Z\"}}', NULL, '2022-12-02 14:58:32', '2022-12-02 14:58:32');
INSERT INTO `activity_log` VALUES (4, 'default', 'updated', 'App\\Models\\Kunjungan', 'updated', 8, 'App\\Models\\Operator', 11, '{\"old\": {\"anamnesa\": null, \"diagnosa\": null, \"dokter_id\": null, \"keterangan\": null, \"updated_at\": \"2022-12-02T07:58:32.000000Z\", \"anamnesa_at\": null, \"rencana_tindakan\": null, \"pelaksanaan_layanan\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"edukasi_hasil_pemeriksaan\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}, \"attributes\": {\"anamnesa\": \"1\", \"diagnosa\": \"[\\\"2\\\"]\", \"dokter_id\": 11, \"keterangan\": \"1\", \"updated_at\": \"2022-12-02T07:59:01.000000Z\", \"anamnesa_at\": \"2022-12-02 14:59:01\", \"rencana_tindakan\": \"[\\\"4\\\"]\", \"pelaksanaan_layanan\": \"1\", \"rencana_medikamentosa\": 0, \"edukasi_tindakan_medis\": 1, \"edukasi_hasil_pemeriksaan\": 1, \"edukasi_penjelasan_penyakit\": 1, \"edukasi_komplikasi_risiko_pengobatan\": 0}}', NULL, '2022-12-02 14:59:01', '2022-12-02 14:59:01');
INSERT INTO `activity_log` VALUES (5, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 9, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 2, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 11, \"pasien_id\": 1, \"created_at\": \"2022-12-02T09:02:54.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-02T09:02:54.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-02 16:02:54\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-02 16:02:54', '2022-12-02 16:02:54');
INSERT INTO `activity_log` VALUES (6, 'default', 'updated', 'App\\Models\\Kunjungan', 'updated', 9, 'App\\Models\\Operator', 1, '{\"old\": {\"updated_at\": \"2022-12-02T09:02:54.000000Z\", \"pemeriksaan_at\": null, \"pemeriksaan_suhu\": null, \"pemeriksaan_tensi\": null, \"pemeriksaan_penunjang\": null, \"pemeriksaan_pernafasan\": null, \"pemeriksaan_tekanan_darah\": null}, \"attributes\": {\"updated_at\": \"2022-12-02T09:05:58.000000Z\", \"pemeriksaan_at\": \"2022-12-02 16:05:58\", \"pemeriksaan_suhu\": 1, \"pemeriksaan_tensi\": 1, \"pemeriksaan_penunjang\": \"test\", \"pemeriksaan_pernafasan\": 1, \"pemeriksaan_tekanan_darah\": \"1\"}}', NULL, '2022-12-02 16:05:58', '2022-12-02 16:05:58');
INSERT INTO `activity_log` VALUES (7, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 10, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 2, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 12, \"pasien_id\": 1, \"created_at\": \"2022-12-02T09:20:39.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 2, \"updated_at\": \"2022-12-02T09:20:39.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-02 16:20:39\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-02 16:20:39', '2022-12-02 16:20:39');
INSERT INTO `activity_log` VALUES (8, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 11, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 3, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 5, \"pasien_id\": 1, \"created_at\": \"2022-12-02T09:46:52.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-02T09:46:52.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-02 16:46:52\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-02 16:46:52', '2022-12-02 16:46:52');
INSERT INTO `activity_log` VALUES (9, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 12, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 1, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 14, \"pasien_id\": 1, \"created_at\": \"2022-12-05T02:08:49.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-05T02:08:49.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-05 09:08:49\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-05 09:08:49', '2022-12-05 09:08:49');
INSERT INTO `activity_log` VALUES (10, 'default', 'updated', 'App\\Models\\Kunjungan', 'updated', 12, 'App\\Models\\Operator', 1, '{\"old\": {\"poli_id\": 1, \"updated_at\": \"2022-12-05T02:08:49.000000Z\"}, \"attributes\": {\"poli_id\": 2, \"updated_at\": \"2022-12-05T02:19:26.000000Z\"}}', NULL, '2022-12-05 09:19:26', '2022-12-05 09:19:26');
INSERT INTO `activity_log` VALUES (11, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 13, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 2, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 14, \"pasien_id\": 1, \"created_at\": \"2022-12-05T02:38:26.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-05T02:38:26.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-05 09:38:26\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-05 09:38:26', '2022-12-05 09:38:26');
INSERT INTO `activity_log` VALUES (12, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 14, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 2, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 14, \"pasien_id\": 1, \"created_at\": \"2022-12-05T02:40:27.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-05T02:40:27.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-05 09:40:27\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-05 09:40:27', '2022-12-05 09:40:27');
INSERT INTO `activity_log` VALUES (13, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 15, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 2, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 14, \"pasien_id\": 1, \"created_at\": \"2022-12-05T02:41:09.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-05T02:41:09.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-05 09:41:09\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-05 09:41:09', '2022-12-05 09:41:09');
INSERT INTO `activity_log` VALUES (14, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 16, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 2, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 14, \"pasien_id\": 1, \"created_at\": \"2022-12-05T02:42:36.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-05T02:42:36.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-05 09:42:36\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-05 09:42:36', '2022-12-05 09:42:36');
INSERT INTO `activity_log` VALUES (15, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 17, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 2, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 14, \"pasien_id\": 1, \"created_at\": \"2022-12-05T03:20:24.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-05T03:20:24.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-05 10:20:24\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-05 10:20:24', '2022-12-05 10:20:24');
INSERT INTO `activity_log` VALUES (16, 'default', 'updated', 'App\\Models\\Kunjungan', 'updated', 12, 'App\\Models\\Operator', 1, '{\"old\": {\"updated_at\": \"2022-12-05T02:19:26.000000Z\", \"pemeriksaan_at\": null, \"pemeriksaan_suhu\": null, \"pemeriksaan_tensi\": null, \"pemeriksaan_penunjang\": null, \"pemeriksaan_pernafasan\": null, \"pemeriksaan_tekanan_darah\": null}, \"attributes\": {\"updated_at\": \"2022-12-05T04:38:32.000000Z\", \"pemeriksaan_at\": \"2022-12-05 11:38:32\", \"pemeriksaan_suhu\": 1, \"pemeriksaan_tensi\": 1, \"pemeriksaan_penunjang\": \"test\", \"pemeriksaan_pernafasan\": 1, \"pemeriksaan_tekanan_darah\": \"1\"}}', NULL, '2022-12-05 11:38:32', '2022-12-05 11:38:32');
INSERT INTO `activity_log` VALUES (17, 'default', 'updated', 'App\\Models\\Kunjungan', 'updated', 12, 'App\\Models\\Operator', 14, '{\"old\": {\"hamil\": null, \"alergi\": null, \"menyusui\": null, \"updated_at\": \"2022-12-05T04:38:32.000000Z\", \"medikamentosa_at\": null, \"rencana_medikamentosa\": null}, \"attributes\": {\"hamil\": 0, \"alergi\": 0, \"menyusui\": 0, \"updated_at\": \"2022-12-05T04:41:12.000000Z\", \"medikamentosa_at\": \"2022-12-05 11:41:12\", \"rencana_medikamentosa\": 1}}', NULL, '2022-12-05 11:41:12', '2022-12-05 11:41:12');
INSERT INTO `activity_log` VALUES (18, 'default', 'updated', 'App\\Models\\Kunjungan', 'updated', 12, 'App\\Models\\Operator', 14, '{\"old\": {\"anamnesa\": null, \"diagnosa\": null, \"keterangan\": null, \"updated_at\": \"2022-12-05T04:41:12.000000Z\", \"anamnesa_at\": null, \"rencana_tindakan\": null, \"edukasi_tindakan_medis\": null, \"edukasi_hasil_pemeriksaan\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}, \"attributes\": {\"anamnesa\": \"test\", \"diagnosa\": \"[\\\"3\\\"]\", \"keterangan\": \"test\", \"updated_at\": \"2022-12-05T04:41:56.000000Z\", \"anamnesa_at\": \"2022-12-05 11:41:56\", \"rencana_tindakan\": \"[\\\"2\\\"]\", \"edukasi_tindakan_medis\": 1, \"edukasi_hasil_pemeriksaan\": 1, \"edukasi_penjelasan_penyakit\": 1, \"edukasi_komplikasi_risiko_pengobatan\": 1}}', NULL, '2022-12-05 11:41:56', '2022-12-05 11:41:56');
INSERT INTO `activity_log` VALUES (19, 'default', 'updated', 'App\\Models\\Kunjungan', 'updated', 12, 'App\\Models\\Operator', 1, '{\"old\": {\"updated_at\": \"2022-12-05T04:41:56.000000Z\", \"verified_at\": null, \"verified_by\": null}, \"attributes\": {\"updated_at\": \"2022-12-05T06:15:47.000000Z\", \"verified_at\": \"2022-12-05 13:15:47\", \"verified_by\": 1}}', NULL, '2022-12-05 13:15:47', '2022-12-05 13:15:47');
INSERT INTO `activity_log` VALUES (20, 'default', 'created', 'App\\Models\\Kunjungan', 'created', 18, 'App\\Models\\Operator', 1, '{\"attributes\": {\"hamil\": null, \"alergi\": null, \"poli_id\": 2, \"anamnesa\": null, \"diagnosa\": null, \"menyusui\": null, \"dokter_id\": 14, \"pasien_id\": 1, \"created_at\": \"2022-12-05T06:17:59.000000Z\", \"created_by\": 1, \"keterangan\": null, \"layanan_id\": 1, \"updated_at\": \"2022-12-05T06:17:59.000000Z\", \"anamnesa_at\": null, \"verified_at\": null, \"verified_by\": null, \"paramedis_id\": 7, \"rencana_rujuk\": null, \"pemeriksaan_at\": null, \"medikamentosa_at\": null, \"pemeriksaan_suhu\": null, \"rencana_tindakan\": null, \"edukasi_lain_lain\": null, \"pemeriksaan_tensi\": null, \"tanggal_kunjungan\": \"2022-12-05 13:17:59\", \"pelaksanaan_layanan\": null, \"pemeriksaan_penunjang\": null, \"rencana_medikamentosa\": null, \"edukasi_tindakan_medis\": null, \"pemeriksaan_pernafasan\": null, \"edukasi_hasil_pemeriksaan\": null, \"pemeriksaan_tekanan_darah\": null, \"edukasi_penjelasan_penyakit\": null, \"edukasi_komplikasi_risiko_pengobatan\": null}}', NULL, '2022-12-05 13:17:59', '2022-12-05 13:17:59');

-- ----------------------------
-- Table structure for diagnosas
-- ----------------------------
DROP TABLE IF EXISTS `diagnosas`;
CREATE TABLE `diagnosas`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 158 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of diagnosas
-- ----------------------------
INSERT INTO `diagnosas` VALUES (1, 'A01', 'Demam Tifoid dan Paratifoid', '2022-10-04 15:23:46', '2022-10-04 15:35:57');
INSERT INTO `diagnosas` VALUES (2, 'A01.0', 'Demam Tifoid', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (3, 'A04.8', 'Other specified bacterial intestinal infections', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (4, 'A09', 'Diarrhoea and gastroenteritis of presumed infectious origin', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (5, 'A15', 'Respiratory tuberculosis, bacteriologically and histological', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (6, 'A16', 'Respiratory tuberculosis, not confirmed bacteriologically or', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (7, 'A18.4', 'Tuberculosis of skin and subcutaneous tissue', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (8, 'A28', 'Other zoonotic bacterial diseases, not elsewhere classified', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (9, 'A49', 'Bacterial infection of unspecified site', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (10, 'A88.1', 'Epidemic vertigo', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (11, 'B02', 'Herpes zoster', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (12, 'B05', 'Campak', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (13, 'B30', 'Viral conjunctivitis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (14, 'B35.6', 'Tinea cruris', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (15, 'B37', 'Candidiasis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (16, 'B86', 'Skabies', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (17, 'C18', 'Malignant neoplasm of colon', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (18, 'C43', 'Malignant melanoma of skin', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (19, 'C51', 'Malignant neoplasm of vulva', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (20, 'C54', 'Tumor ganas pada korpus rahim', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (21, 'D17', 'Benign lipomatous neoplasm', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (22, 'D21', 'Other benign neoplasms of connective and other soft tissue', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (23, 'D25.9', 'Leiomyoma of uterus, unspecified', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (24, 'E04.0', 'Nontoxic diffuse goitre', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (25, 'E05', 'Thyrotoxicosis [hyperthyroidism]', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (26, 'E11', 'Non-insulin-dependent diabetes mellitus', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (27, 'E11.3', 'Non-insulin-dependent diabetes mellitus with ophthalmic complications', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (28, 'E11.6', 'Non-insulin-dependent diabetes mellitus with other specified complications', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (29, 'E78', 'Disorders of lipoprotein metabolism and other lipidaemias', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (30, 'E78.0', 'Pure hypercholesterolaemia', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (31, 'F06.4', 'Organic anxiety disorder', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (32, 'F20', 'Schizophrenia', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (33, 'F32', 'Depressive episode', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (34, 'F80', 'Specific developmental disorders of speech and language', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (35, 'G20', 'Parkinsons disease', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (36, 'G62', 'Other polyneuropathies', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (37, 'H04', 'Disorders of lacrimal system', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (38, 'H10', 'Conjunctivitis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (39, 'H25', 'Senile cataract', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (40, 'H26', 'katarak lainnya', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (41, 'H35', 'Other retinal disorders', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (42, 'H40', 'Glaucoma', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (43, 'H46', 'Optic neuritis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (44, 'H52.0', 'Hypermetropia', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (45, 'H52.1', 'Myopia', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (46, 'H52.2', 'Astigmatism', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (47, 'H52.6', 'Other disorders of refraction', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (48, 'H60', 'Otitis externa', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (49, 'H61.2', 'Impacted cerumen', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (50, 'H65', 'Nonsuppurative otitis media', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (51, 'H66.1', 'Chronic tubotympanic suppurative otitis media', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (52, 'H81.4', 'Vertigo of central origin', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (53, 'I10', 'Hipertensi primer/essensial', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (54, 'I11', 'Hypertensive heart disease', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (55, 'I25', 'Chronic ischaemic heart disease', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (56, 'I34', 'Nonrheumatic mitral valve disorders', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (57, 'I49', 'Other cardiac arrhythmias', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (58, 'I63', 'Cerebral infarction', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (59, 'I64', 'Stroke, not specified as haemorrhage or infarction', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (60, 'I84', 'Haemorrhoids', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (61, 'I86.1', 'Scrotal varices', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (62, 'I95', 'Hypotension', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (63, 'J00', 'Nasofaringitis akut', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (64, 'J02', 'Acute pharyngitis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (65, 'J06', 'Acute upper respiratory infections of multiple and unspecifi', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (66, 'J06.9', 'Infeksi saluran pernapasan akut atas (ISPA), tidak spesifik', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (67, 'J44', 'Other chronic obstructive pulmonary disease', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (68, 'J45', 'Asma', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (69, 'K00.6', 'Disturbances in tooth eruption', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (70, 'K01.1', 'Impacted teeth', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (71, 'K02.0', 'Caries limited to enamel', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (72, 'K02.1', 'Caries of dentine', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (73, 'K04.0', 'Pulpitis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (74, 'K04.1', 'Necrosis of pulp', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (75, 'K04.3', 'Abnormal hard tissue formation in pulp', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (76, 'K04.7', 'Periapical abscess without sinus', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (77, 'K05.0', 'Acute gingivitis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (78, 'K06.0', 'Gingival recession', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (79, 'K07.2', 'Anomalies of dental arch relationship', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (80, 'K08.0', 'Exfoliation of teeth due to systemic causes', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (81, 'K08.1', 'Loss of teeth due to accident, extraction or local periodont', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (82, 'K08.3', 'Retained dental root', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (83, 'K12', 'Stomatitis and related lesions', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (84, 'K21', 'Gastro-oesophageal reflux disease', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (85, 'K29', 'Gastritis and duodenitis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (86, 'K29.6', 'Gastritis lainnya', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (87, 'K30', 'Dispepsia', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (88, 'K59.0', 'Constipation', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (89, 'L01.1', 'Impetiginization of other dermatoses', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (90, 'L02', 'Cutaneous abscess, furuncle and carbuncle', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (91, 'L02.9', 'Abses, Furunkel, Karbunkel Kutan', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (92, 'L03', 'Cellulitis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (93, 'L08.0', 'Pyoderma', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (94, 'L30', 'Other dermatitis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (95, 'L50', 'Biduran / Kaligata / Urtikaria', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (96, 'L84', 'Corns and callosities', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (97, 'L97', 'Ulcer of lower limb, not elsewhere classified', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (98, 'L98', 'Gangguan lain pada kulit dan jaringan sub kutan', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (99, 'M10', 'Gout', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (100, 'M13', 'Artritis lainnya', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (101, 'M32', 'Systemic lupus erythematosus', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (102, 'M41', 'Scoliosis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (103, 'M47', 'Spondylosis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (104, 'M54.1', 'Radiculopathy', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (105, 'M54.5', 'Low back pain', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (106, 'M62', 'Other disorders of muscle', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (107, 'M71.0', 'Abscess of bursa', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (108, 'M75', 'Shoulder lesions', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (109, 'M79.1', 'Myalgia', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (110, 'M86', 'Osteomyelitis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (111, 'N13.0', 'Hydronephrosis with ureteropelvic junction obstruction', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (112, 'N18', 'Chronic renal failure', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (113, 'N18.0', 'End-stage renal disease', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (114, 'N28.1', 'Cyst of kidney, acquired', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (115, 'N40', 'Hyperplasia of prostate', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (116, 'N60', 'Benign mammary dysplasia', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (117, 'N81', 'Female genital prolapse', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (118, 'Q90', 'Downs syndrome', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (119, 'R04.2', 'Haemoptysis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (120, 'R50', 'Demam yang tidak diketahui sebabnya', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (121, 'R50.1', 'Persistent fever', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (122, 'R51', 'Sakit kepala', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (123, 'R53', 'Malaise and fatigue', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (124, 'S60', 'Superficial injury of wrist and hand', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (125, 'S83', 'Dislocation, sprain and strain of joints and ligaments of kn', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (126, 'S93', 'Dislocation, sprain and strain of joints and ligaments at an', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (127, 'Z00', 'General examination and investigation of persons without com', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (128, 'Z00.0', 'Pemeriksaan Medis Umum', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (129, 'Z01.2', 'Dental examination', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (130, 'Z03', 'Medical observation and evaluation for suspected diseases an', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (131, 'Z03.0', 'Observation for suspected tuberculosis', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (132, 'Z30', 'Pengelolaan Kontrasepsi', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (133, 'Z30.1', 'Pemasangan alat kontrasepsi', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (134, 'Z30.4', 'Pengawasan penggunaan obat kontrasepsi', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (135, 'Z30.5', 'Pengawasan Pemakaian alat kontrasepsi', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (136, 'Z48', 'Other surgical follow-up care', '2022-10-04 15:23:46', '2022-10-04 15:23:46');
INSERT INTO `diagnosas` VALUES (137, 'K00.1', 'Supernumerary teeth', '2022-11-28 13:38:25', '2022-11-28 13:38:25');
INSERT INTO `diagnosas` VALUES (138, 'K01.0', 'Embedded teeth', '2022-11-28 13:39:00', '2022-11-28 13:39:00');
INSERT INTO `diagnosas` VALUES (139, 'K02.2', 'Caries of Sementum', '2022-11-28 13:40:41', '2022-11-28 13:40:41');
INSERT INTO `diagnosas` VALUES (140, 'K03.0', 'Excessive attrition of teeth', '2022-11-28 13:41:09', '2022-11-28 13:41:09');
INSERT INTO `diagnosas` VALUES (141, 'K03.1', 'Abrasion of teeth', '2022-11-28 13:41:28', '2022-11-28 13:41:28');
INSERT INTO `diagnosas` VALUES (142, 'K03.3', 'Pathological resorption of teeth', '2022-11-28 13:41:53', '2022-11-28 13:41:53');
INSERT INTO `diagnosas` VALUES (143, 'K03.4', 'Hypercementosis', '2022-11-28 13:42:13', '2022-11-28 13:42:13');
INSERT INTO `diagnosas` VALUES (144, 'K03.6', 'Deposits [accretions] on teeth', '2022-11-28 13:42:28', '2022-11-28 13:42:28');
INSERT INTO `diagnosas` VALUES (145, 'K04.4', 'Acute apical periodontitis of pulpal origin', '2022-11-28 13:43:28', '2022-11-28 13:43:28');
INSERT INTO `diagnosas` VALUES (146, 'K04.5', 'Chronic apical periodontitis', '2022-11-28 13:43:55', '2022-11-28 13:43:55');
INSERT INTO `diagnosas` VALUES (147, 'K04.6', 'Periapical abscess with sinus', '2022-11-28 13:44:11', '2022-11-28 13:44:11');
INSERT INTO `diagnosas` VALUES (148, 'K04.8', 'Radicular cyst', '2022-11-28 13:44:32', '2022-11-28 13:44:32');
INSERT INTO `diagnosas` VALUES (149, 'K05.1', 'Chronic gingivitis', '2022-11-28 13:45:17', '2022-11-28 13:45:17');
INSERT INTO `diagnosas` VALUES (150, 'K05.2', 'Aggressive periodontitis', '2022-11-28 13:45:43', '2022-11-28 13:45:43');
INSERT INTO `diagnosas` VALUES (151, 'K05.3', 'Chronic periodontitis', '2022-11-28 13:46:07', '2022-11-28 13:46:07');
INSERT INTO `diagnosas` VALUES (152, 'K05.6', 'Periodontal disease, unspecified', '2022-11-28 13:46:45', '2022-11-28 13:46:45');
INSERT INTO `diagnosas` VALUES (153, 'K06.1', 'Gingival enlargement', '2022-11-28 13:47:17', '2022-11-28 13:47:17');
INSERT INTO `diagnosas` VALUES (154, 'K06.8', 'Oth disrd of gingiva and edentulous alveolar ridge', '2022-11-28 13:47:38', '2022-11-28 13:47:38');
INSERT INTO `diagnosas` VALUES (155, 'K10.3', 'Dry Socket', '2022-11-28 13:50:18', '2022-11-28 13:50:18');
INSERT INTO `diagnosas` VALUES (156, 'K07.3', 'Anomalies of tooth position', '2022-11-28 13:51:54', '2022-11-28 13:51:54');
INSERT INTO `diagnosas` VALUES (157, 'K07.6', 'Temporomandibular joint disorders', '2022-11-28 13:52:16', '2022-11-28 13:52:16');

-- ----------------------------
-- Table structure for fakultas_units
-- ----------------------------
DROP TABLE IF EXISTS `fakultas_units`;
CREATE TABLE `fakultas_units`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fakultas_unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 39 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of fakultas_units
-- ----------------------------
INSERT INTO `fakultas_units` VALUES (1, '01', 'Syari`ah', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (2, '02', 'Dakwah', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (3, '03', 'Tarbiyah dan Keguruan', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (4, '04', 'Hukum', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (5, '05', 'Psikologi', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (6, '06', 'MIPA', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (7, '07', 'Teknik', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (8, '08', 'Ilmu Komunikasi', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (9, '09', 'Ekonomi dan Bisnis', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (10, '10', 'Kedokteran', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (11, '11', 'Pascasarjana', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (12, '30', 'Badan Pengawas Yayasan', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (13, '31', 'Keuangan Yayasan', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (14, '32', 'Lembaga Penelitian dan Pengabdian Kepada Masyarakat (LPPM)', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (15, '33', 'Lembaga Studi Islam dan Pengembangan Kepribadian (LSIPK)', '2022-07-29 16:03:38', '2022-07-29 16:03:38');
INSERT INTO `fakultas_units` VALUES (16, '34', 'Badan Penjaminan Mutu (BPM)', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (17, '35', 'Komunikasi dan Humas', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (18, '36', 'Keuangan Universitas', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (19, '37', 'Pengembangan Sumber Daya Manusia dan Administrasi Umum', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (20, '38', 'Kerjasama Dalam Negeri', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (21, '39', 'Umum', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (22, '40', 'Pengembangan Sistem Informasi dan Teknologi', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (23, '41', 'Akademik dan Karir Dosen', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (24, '42', 'Kemahasiswaan dan Alumni', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (25, '43', 'UPT. Perpustakaan', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (26, '44', 'Sarana & Prasarana', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (27, '45', 'UPT. Bahasa', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (28, '46', 'UPT. Kesehatan', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (29, '47', 'Yayasan', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (30, '48', 'Perencanaan dan Pengembangan Kelembagaan', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (31, '50', 'Sekretariat Rektor', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (32, '49', 'Lembaga Sertifikasi Profesi Unisba (LSPU)', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (33, '51', 'UPT E-Learning', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (34, '52', 'UPT Publikasi Ilmiah', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (35, '53', 'Peningkatan dan Pengembangan Aktivitas Instruksional', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (36, '54', 'Pendidikan Agama Islam, Pesantren, dan Mata Kuliah Pengembangan Kepribadian', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (37, '55', 'Peningkatan Ruhul Islam dan Pengelolaan Masjid', '2022-07-29 16:03:39', '2022-07-29 16:03:39');
INSERT INTO `fakultas_units` VALUES (38, '56', 'Kantor Urusan Internasional', '2022-07-29 16:03:39', '2022-07-29 16:03:39');

-- ----------------------------
-- Table structure for hubungan_keluargas
-- ----------------------------
DROP TABLE IF EXISTS `hubungan_keluargas`;
CREATE TABLE `hubungan_keluargas`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `hubungan_keluarga` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of hubungan_keluargas
-- ----------------------------
INSERT INTO `hubungan_keluargas` VALUES (1, 'Ayah', '2022-09-22 11:38:45', '2022-09-22 11:38:45');
INSERT INTO `hubungan_keluargas` VALUES (2, 'Ibu', '2022-09-22 11:38:45', '2022-09-22 11:38:45');
INSERT INTO `hubungan_keluargas` VALUES (3, 'Anak', '2022-09-22 11:38:45', '2022-09-22 11:38:45');
INSERT INTO `hubungan_keluargas` VALUES (4, 'Saudara', '2022-09-22 11:38:45', '2022-09-22 11:38:45');
INSERT INTO `hubungan_keluargas` VALUES (5, 'Suami', '2022-09-28 11:07:24', '2022-09-28 11:07:24');
INSERT INTO `hubungan_keluargas` VALUES (6, 'Istri', '2022-09-28 11:07:30', '2022-09-28 11:07:30');

-- ----------------------------
-- Table structure for jenis_identitas
-- ----------------------------
DROP TABLE IF EXISTS `jenis_identitas`;
CREATE TABLE `jenis_identitas`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `jenis_identitas` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of jenis_identitas
-- ----------------------------
INSERT INTO `jenis_identitas` VALUES (1, 'No. KK', '2022-09-22 13:29:30', '2022-09-22 13:29:30');
INSERT INTO `jenis_identitas` VALUES (2, 'NPM', '2022-09-22 13:29:30', '2022-09-22 13:29:30');
INSERT INTO `jenis_identitas` VALUES (3, 'NIK Pegawai', '2022-09-22 13:29:30', '2022-09-22 13:29:30');
INSERT INTO `jenis_identitas` VALUES (4, 'KTP', '2022-12-01 13:29:30', '2022-12-01 13:29:30');

-- ----------------------------
-- Table structure for kontrol_informasi_obats
-- ----------------------------
DROP TABLE IF EXISTS `kontrol_informasi_obats`;
CREATE TABLE `kontrol_informasi_obats`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kunjungan_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_resep` tinyint(1) NOT NULL,
  `paraf_dokter` tinyint(1) NOT NULL,
  `identifikasi_pasien` tinyint(1) NOT NULL,
  `usia_tanggal_lahir` tinyint(1) NOT NULL,
  `tinggi_badan_berat_badan` tinyint(1) NOT NULL,
  `nama_obat` tinyint(1) NOT NULL,
  `kekuatan_sediaan` tinyint(1) NOT NULL,
  `jumlah_obat` tinyint(1) NOT NULL,
  `signa` tinyint(1) NOT NULL,
  `verifikasi` tinyint(1) NOT NULL,
  `duplikasi` tinyint(1) NOT NULL,
  `kontra_indikasi` tinyint(1) NOT NULL,
  `interaksi` tinyint(1) NOT NULL,
  `dosis_tak_lazim` tinyint(1) NOT NULL,
  `alergi` tinyint(1) NOT NULL,
  `benar_obat` tinyint(1) NOT NULL,
  `benar_dosis` tinyint(1) NOT NULL,
  `benar_pasien` tinyint(1) NOT NULL,
  `benar_waktu` tinyint(1) NOT NULL,
  `benar_rute_pemberian` tinyint(1) NOT NULL,
  `konseling` tinyint(1) NOT NULL,
  `PIO` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of kontrol_informasi_obats
-- ----------------------------

-- ----------------------------
-- Table structure for kunjungans
-- ----------------------------
DROP TABLE IF EXISTS `kunjungans`;
CREATE TABLE `kunjungans`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pasien_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_kunjungan` datetime NOT NULL,
  `layanan_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `poli_id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `paramedis_id` bigint(20) UNSIGNED NOT NULL,
  `dokter_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `verified_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `anamnesa` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `diagnosa` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `keterangan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pemeriksaan_suhu` double(8, 2) NULL DEFAULT NULL,
  `pemeriksaan_tensi` double(8, 2) NULL DEFAULT NULL,
  `pemeriksaan_tekanan_darah` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `pemeriksaan_pernafasan` bigint(20) NULL DEFAULT NULL,
  `pemeriksaan_penunjang` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `edukasi_penjelasan_penyakit` tinyint(1) NULL DEFAULT NULL,
  `edukasi_hasil_pemeriksaan` tinyint(1) NULL DEFAULT NULL,
  `edukasi_tindakan_medis` tinyint(1) NULL DEFAULT NULL,
  `edukasi_komplikasi_risiko_pengobatan` tinyint(1) NULL DEFAULT NULL,
  `edukasi_lain_lain` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `rencana_medikamentosa` tinyint(1) NULL DEFAULT NULL,
  `rencana_tindakan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `rencana_rujuk` tinyint(1) NULL DEFAULT NULL,
  `pelaksanaan_layanan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `menyusui` tinyint(1) NULL DEFAULT NULL,
  `hamil` tinyint(1) NULL DEFAULT NULL,
  `alergi` tinyint(1) NULL DEFAULT NULL,
  `pemeriksaan_at` datetime NULL DEFAULT NULL,
  `anamnesa_at` datetime NULL DEFAULT NULL,
  `verified_at` datetime NULL DEFAULT NULL,
  `medikamentosa_at` datetime NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of kunjungans
-- ----------------------------
INSERT INTO `kunjungans` VALUES (7, 1, '2022-12-01 14:44:21', 1, 1, 1, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2022-12-01 14:44:21', '2022-12-01 14:44:21');
INSERT INTO `kunjungans` VALUES (8, 1, '2022-12-02 14:53:22', 1, 1, 1, 7, 11, 1, '1', '[\"2\"]', '1', 1.00, 1.00, '1', 1, 'test', 1, 1, 1, 0, NULL, 1, '[\"4\"]', NULL, '1', 0, 0, 0, '2022-12-02 14:54:56', '2022-12-02 14:59:01', '2022-12-05 13:15:47', NULL, '2022-12-02 14:53:22', '2022-12-02 14:59:01');
INSERT INTO `kunjungans` VALUES (9, 1, '2022-12-02 16:02:54', 1, 2, 1, 0, 11, NULL, NULL, NULL, NULL, 1.00, 1.00, '1', 1, 'test', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2022-12-02 16:05:58', NULL, NULL, NULL, '2022-12-02 16:02:54', '2022-12-02 16:05:58');
INSERT INTO `kunjungans` VALUES (10, 1, '2022-12-02 16:20:39', 2, 2, 1, 0, 12, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2022-12-02 16:20:39', '2022-12-02 16:20:39');
INSERT INTO `kunjungans` VALUES (11, 1, '2022-12-02 16:46:52', 1, 3, 1, 0, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2022-12-02 16:46:52', '2022-12-02 16:46:52');
INSERT INTO `kunjungans` VALUES (12, 1, '2022-12-05 09:08:49', 1, 2, 1, 7, 14, 1, 'test', '[\"3\"]', 'test', 1.00, 1.00, '1', 1, 'test', 1, 1, 1, 1, NULL, 1, '[\"2\"]', NULL, NULL, 0, 0, 0, '2022-12-05 11:38:32', '2022-12-05 11:41:56', '2022-12-05 13:15:47', '2022-12-05 11:41:12', '2022-12-05 09:08:49', '2022-12-05 13:15:47');
INSERT INTO `kunjungans` VALUES (18, 1, '2022-12-05 13:17:59', 1, 2, 1, 7, 14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2022-12-05 13:17:59', '2022-12-05 13:17:59');

-- ----------------------------
-- Table structure for layanans
-- ----------------------------
DROP TABLE IF EXISTS `layanans`;
CREATE TABLE `layanans`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `layanan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of layanans
-- ----------------------------
INSERT INTO `layanans` VALUES (1, 'Umum', '2022-10-04 13:58:32', '2022-10-04 13:58:32');
INSERT INTO `layanans` VALUES (2, 'BPJS', '2022-10-04 13:58:32', '2022-10-04 13:58:32');

-- ----------------------------
-- Table structure for medikamentosa_pasiens
-- ----------------------------
DROP TABLE IF EXISTS `medikamentosa_pasiens`;
CREATE TABLE `medikamentosa_pasiens`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kunjungan_id` bigint(20) UNSIGNED NOT NULL,
  `medikamentosa_id` bigint(20) UNSIGNED NOT NULL,
  `harga` decimal(8, 2) NULL DEFAULT NULL,
  `jumlah` int(11) NULL DEFAULT NULL,
  `total` decimal(8, 2) NULL DEFAULT NULL,
  `dosis` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `penggunaan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of medikamentosa_pasiens
-- ----------------------------
INSERT INTO `medikamentosa_pasiens` VALUES (5, 8, 117, 12578.00, 12, 150936.00, '4x3', 'test', '2022-10-18 10:18:53', '2022-10-19 09:01:41');
INSERT INTO `medikamentosa_pasiens` VALUES (7, 8, 1, 780.00, 6, 4680.00, '4', 'test', '2022-10-18 11:05:24', '2022-10-19 09:01:41');
INSERT INTO `medikamentosa_pasiens` VALUES (8, 5, 1, 780.00, 12, 9360.00, '3x2', 'test', '2022-10-19 09:03:06', '2022-10-19 09:03:23');
INSERT INTO `medikamentosa_pasiens` VALUES (9, 5, 2, 450.00, 11, 4950.00, '3x4', 'test2', '2022-10-19 09:03:23', '2022-10-19 09:03:23');
INSERT INTO `medikamentosa_pasiens` VALUES (10, 6, 117, 12578.00, 12, 150936.00, '4x3', 'test', '2022-10-19 14:43:00', '2022-10-19 14:43:00');
INSERT INTO `medikamentosa_pasiens` VALUES (12, 6, 3, 333.00, 13, 4329.00, '4x5', 'test2', '2022-10-19 14:43:25', '2022-10-19 14:43:25');
INSERT INTO `medikamentosa_pasiens` VALUES (39, 12, 4, 700.00, 1, 700.00, '1', '1', '2022-12-05 11:41:12', '2022-12-05 11:41:12');
INSERT INTO `medikamentosa_pasiens` VALUES (40, 12, 3, 333.00, 2, 666.00, '2', '2', '2022-12-05 11:41:37', '2022-12-05 11:41:37');

-- ----------------------------
-- Table structure for medikamentosas
-- ----------------------------
DROP TABLE IF EXISTS `medikamentosas`;
CREATE TABLE `medikamentosas`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `satuan_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `harga` decimal(8, 2) NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 201 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of medikamentosas
-- ----------------------------
INSERT INTO `medikamentosas` VALUES (1, 'Acyclovir ', 2, 780.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (2, 'Afolat', 2, 450.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (3, 'Allopurinol 100 mg', 2, 333.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (4, 'Allopurinol 300 mg', 2, 700.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (5, 'Alpara', 2, 850.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (6, 'Ambroxol', 2, 350.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (7, 'Amlodipine 5', 2, 1200.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (8, 'Amlodipine 10', 2, 2100.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (9, 'Ambeven', 2, 1200.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (10, 'Antiza', 2, 1400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (11, 'Aspilet', 2, 700.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (12, 'Astherin', 2, 950.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (13, 'Bisoprolol', 2, 2168.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (14, 'Biomega', 2, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (15, 'Bronkis', 2, 180.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (16, 'Calcifar', 2, 2000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (17, 'Captropil 12,5', 2, 150.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (18, 'Captropil 25', 2, 200.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (19, 'Cargesic', 2, 1650.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (20, 'Caviplex', 2, 100.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (21, 'Cavicur', 2, 1400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (22, 'Cedocard', 2, 1400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (23, 'Cefadroxyl', 2, 1050.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (24, 'Cetirizine', 2, 400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (25, 'cefixime 100 mg', 2, 1787.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (26, 'Cefixime 200 mg', 2, 5647.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (27, 'Clindamycin 300', 2, 1500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (28, 'Clindamycin 150', 2, 1300.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (29, 'Coroflox (10)', 2, 20600.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (30, 'Corovit', 2, 1140.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (31, 'Combantrin 125', 2, 3500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (32, 'Combantrin 250', 2, 7500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (33, 'Crofed', 2, 2040.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (34, 'Ctm', 2, 200.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (35, 'Cataflam', 2, 7388.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (36, 'Daneuron', 2, 740.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (37, 'Degirol', 2, 1320.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (38, 'Demacolin', 2, 600.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (39, 'Digoxin', 2, 200.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (40, 'Dextral', 2, 650.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (41, 'Dextral F', 2, 700.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (42, 'Dohikat', 2, 1000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (43, 'Epatin', 2, 5600.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (44, 'Enfavit', 2, 3300.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (45, 'Eryra', 2, 1800.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (46, 'Fixatic', 2, 23000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (47, 'Floxigra', 2, 1240.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (48, 'Flucodin ', 2, 1950.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (49, 'Flutamol', 2, 1196.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (50, 'FG Troches', 2, 1400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (51, 'Gastrucid', 2, 609.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (52, 'Glibenclamide', 2, 219.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (53, 'Gradiab', 2, 1500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (54, 'Grafachlor', 2, 370.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (55, 'Grafalin 2mg', 2, 300.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (56, 'Grafalin 4mg', 2, 400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (57, 'Gralixa', 2, 300.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (58, 'Grafazole', 2, 661.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (59, 'Grafamic', 2, 500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (60, 'Histigo', 2, 1800.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (61, 'Hufadextamin', 2, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (62, 'Hufadine', 2, 400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (63, 'Hufadone', 2, 367.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (64, 'Hufanoxyl', 2, 1221.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (65, 'Hufabion', 2, 400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (66, 'Hufaticol', 2, 1400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (67, 'Inamid', 2, 400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (68, 'Intunal f', 2, 1031.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (69, 'ketokonazole', 2, 550.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (70, 'kunavit', 2, 2100.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (71, 'konibal', 2, 2053.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (72, 'konimag susp 7 ml', 2, 1320.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (73, 'konimag susp 10 ml', 2, 1833.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (74, 'lansoprazole', 2, 1689.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (75, 'L-bio', 2, 7500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (76, 'Lacto B', 2, 7000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (77, 'Max C', 2, 3500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (78, 'Methylpred 4mg', 2, 550.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (79, 'Meloxicam 7,5mg', 2, 840.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (80, 'Meloxicam 15mg', 2, 1490.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (81, 'Metformin', 2, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (82, 'Mefinal', 2, 1739.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (83, 'Mirasic 500', 2, 880.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (84, 'Mirasic F 650', 2, 1045.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (85, 'Molagit', 2, 615.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (86, 'Navoren', 2, 900.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (87, 'Neuralgin', 2, 1000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (88, 'Netfad', 2, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (89, 'neuromec ', 2, 800.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (90, 'nexitra', 2, 4204.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (91, 'Kalmethason', 2, 140.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (92, 'omeprazole', 2, 664.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (93, 'ostella', 2, 4000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (94, 'Penmox', 2, 4200.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (95, 'Piroxicam ', 2, 200.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (96, 'Ponalar', 2, 2100.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (97, 'Ramolit', 2, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (98, 'Repass', 2, 1470.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (99, 'Renabetik', 2, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (100, 'sultrimmix', 2, 950.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (101, 'spasminal', 2, 900.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (102, 'simvastatin 10 mg', 2, 692.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (103, 'simvastatin 20 mg', 2, 1283.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (104, 'Sumagesic', 2, 279.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (105, 'Teosal', 2, 300.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (106, 'Trombo Aspilet', 2, 3474.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (107, 'Superhoid', 2, 12500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (108, 'ultilox tab', 2, 1100.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (109, 'ulcron tab', 2, 2250.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (110, 'ulfraz', 2, 13800.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (111, 'voltadex', 2, 707.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (112, 'Zicafen', 2, 805.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (113, 'Zipha', 2, 953.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (114, 'Ersolon 4', 2, 117.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (115, 'Relaxon', 2, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (116, 'antiza syr', 1, 25000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (117, 'bronchitin syr', 1, 12578.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (118, 'bufantacyd syr', 1, 10000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (119, 'caviplex syr', 1, 13000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (120, 'corovit syr', 1, 31500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (121, 'crofed syr', 1, 26400.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (122, 'colllerin syr', 1, 22000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (123, 'cefixime syr', 1, 24750.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (124, 'cefadroxyl syr', 1, 10500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (125, 'curcuma syr', 1, 13000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (126, 'dianicol syr', 1, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (127, 'dextral syr', 1, 12250.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (128, 'domperidon syr', 1, 15000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (129, 'eryra syr', 1, 27000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (130, 'farsifen syr', 1, 13798.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (131, 'fasidol syr', 1, 12040.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (132, 'fasidol f syr', 1, 14450.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (133, 'glisend syr', 1, 12027.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (134, 'halmezyn syr', 1, 39000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (135, 'hufanoxyl syr', 1, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (136, 'kompolax syr', 1, 15000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (137, 'Kaolin pectin', 1, 8000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (138, 'molapect 15mg/5ml', 1, 13798.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (139, 'molapect 30mg/5ml', 1, 15000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (140, 'Molafate syr', 1, 25000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (141, 'novaxifen syr', 1, 11000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (142, 'paraco syr', 1, 25500.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (143, 'penmox syr', 1, 39000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (144, 'penmox f syr', 1, 48000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (145, 'pimtakol', 1, 20000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (146, 'sultrimix syr', 1, 17000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (147, 'Sucralfate syr', 1, 25000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (148, 'ultilox syr', 1, 45000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (149, 'ulcron syr', 1, 63000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (150, 'trisella syr', 1, 35200.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (151, 'visine', 3, 15000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (152, 'insto k', 3, 14000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (153, 'hydrocortison 1%', 3, 9000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (154, 'hydrocortison 2,5%', 3, 7040.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (155, 'salep 2-4', 3, 5000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (156, 'bioplacenton', 3, 21000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (157, 'acyclovir cr', 3, 4000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (158, 'benoson', 3, 23000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (159, 'benoson-n', 3, 19000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (160, 'betametason', 3, 3000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (161, 'bevalex', 3, 16896.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (162, 'dexigen', 3, 23320.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (163, 'rogencin cr', 3, 23000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (164, 'gentamicin cr', 3, 3800.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (165, 'ximex konigen', 3, 20533.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (166, 'miconazole cr', 3, 5775.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (167, 'ketokonazole cr', 3, 5833.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (168, 'heltiskin', 3, 27800.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (169, 'moteson', 3, 57200.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (170, 'alletrol', 3, 25850.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (171, 'erla slp mata', 3, 15550.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (172, 'erla plus tts mata', 3, 36700.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (173, 'erla tts telinga', 3, 11450.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (174, 'genoint', 3, 11000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (175, 'molacream', 3, 17882.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (176, '', 3, 600.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (177, 'betadine gargle', 3, 15000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (178, 'combiven', 3, 15000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (179, 'ventolin', 3, 12000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (180, 'One med Test', 3, 5000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (181, 'Hansaplas', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (182, 'Salisil KF', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (183, 'trombophob', 3, 68063.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (184, 'scabimite', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (185, 'alkohol/L', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (186, 'nacl', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (187, 'lang kp 15', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (188, 'Ultrafix 5m', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (189, 'neurobion inj', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (190, 'kasa steril', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (191, 'keterolac inj ph', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (192, 'ranitidine inj hx', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (193, 'Dexamethason inj', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (194, 'Dulcolax', 3, 15000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (195, 'Alkohol swab', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (196, 'Masker karet om plus', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (197, 'Masker karet om', 3, NULL, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (198, 'Btadine sol 30', 3, 25000.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (199, 'Trisela', 3, 16140.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');
INSERT INTO `medikamentosas` VALUES (200, 'Sanorin hijau', 3, 16853.00, '2022-10-05 11:34:48', '2022-10-05 11:34:48');

-- ----------------------------
-- Table structure for menus
-- ----------------------------
DROP TABLE IF EXISTS `menus`;
CREATE TABLE `menus`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `kategori` enum('1','2','3','4') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `index` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `parents` tinyint(4) NULL DEFAULT NULL,
  `childrens` json NULL,
  `permission_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of menus
-- ----------------------------
INSERT INTO `menus` VALUES (1, 'Setting', NULL, NULL, '1', '0', NULL, NULL, 68, '2022-09-21 10:42:42', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (2, 'Master', 'archive', NULL, '2', '1', NULL, '[{\"id\": 4}, {\"id\": 17}, {\"id\": 18}, {\"id\": 19}, {\"id\": 21}, {\"id\": 23}, {\"id\": 22}]', NULL, '2022-09-21 11:20:48', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (4, 'Pasien', NULL, 'pasiens', '2', '1.0', 2, NULL, 27, '2022-09-21 11:37:34', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (10, 'Kunjungan', NULL, NULL, '1', '2', NULL, NULL, 69, '2022-09-22 09:48:10', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (11, 'Pendaftaran', 'clipboard', 'pendaftarans', '2', '4', NULL, NULL, 23, '2022-09-22 09:56:17', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (13, 'Pemeriksaan', 'list-check', 'pemeriksaans', '2', '5', NULL, NULL, 39, '2022-09-27 11:21:22', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (17, 'Layanan', NULL, 'layanans', '2', '1.1', 2, NULL, 31, '2022-09-28 09:30:13', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (18, 'Hubungan Keluarga', NULL, 'hubungan-keluargas', '2', '1.2', 2, NULL, 35, '2022-09-28 09:30:35', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (19, 'Diagnosa', NULL, 'diagnosas', '2', '1.3', 2, NULL, 44, '2022-09-29 15:48:28', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (21, 'Poli', 'lungs', 'polis', '2', '1.4', 2, NULL, 52, '2022-10-04 08:55:11', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (22, 'Tindakan', NULL, 'tindakans', '2', '1.6', 2, NULL, 60, '2022-10-05 09:01:47', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (23, 'Medikamentosa', NULL, 'medikamentosas', '2', '1.5', 2, NULL, 56, '2022-10-05 09:02:09', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (24, 'Diagnosa Gigi & Mulut', 'activity', 'diagnosa-gigis', '2', '7', NULL, NULL, 65, '2022-10-20 10:02:46', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (25, 'Diagnosa Umum', 'activity', 'diagnosa-umums', '2', '6', NULL, NULL, 42, '2022-10-20 10:03:47', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (26, 'Kunjungan', 'journal-bookmark', 'kunjungans', '2', '3', NULL, '[{\"id\": 28}, {\"id\": 29}]', NULL, '2022-10-20 11:00:36', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (28, 'Umum', NULL, 'kunjungans', '2', '3.0', 26, NULL, 66, '2022-10-20 11:11:17', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (29, 'Gigi', NULL, 'kunjungan-gigis', '2', '3.1', 26, NULL, 67, '2022-10-20 11:11:35', '2022-11-28 11:19:19');
INSERT INTO `menus` VALUES (30, 'Kontrol Informasi Obat', 'toggle-on', 'kontrol-informasi-obats', '2', '8', NULL, NULL, 73, '2022-11-28 11:18:17', '2022-12-02 14:36:51');
INSERT INTO `menus` VALUES (31, 'Log Aktifitas', 'person-lines-fill', 'log-aktifitas', '2', NULL, NULL, NULL, 74, '2022-12-02 14:45:57', '2022-12-02 15:00:23');

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 70 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of migrations
-- ----------------------------
INSERT INTO `migrations` VALUES (1, '2019_12_14_000001_create_personal_access_tokens_table', 1);
INSERT INTO `migrations` VALUES (2, '2022_09_15_015519_create_operators_table', 1);
INSERT INTO `migrations` VALUES (3, '2022_09_19_014911_create_permission_tables', 2);
INSERT INTO `migrations` VALUES (4, '2022_09_19_024644_add_column_to_permissions', 3);
INSERT INTO `migrations` VALUES (10, '2022_09_20_113119_create_menus_table', 4);
INSERT INTO `migrations` VALUES (11, '2022_09_20_142441_add_column_to_operators', 4);
INSERT INTO `migrations` VALUES (12, '2022_09_21_103917_add_column_to_menus', 4);
INSERT INTO `migrations` VALUES (13, '2022_09_21_135505_add_column_to_menus', 5);
INSERT INTO `migrations` VALUES (14, '2022_09_22_091046_create_pasiens_table', 6);
INSERT INTO `migrations` VALUES (15, '2022_09_22_113438_create_hubungan_keluargas_table', 7);
INSERT INTO `migrations` VALUES (16, '2022_09_22_132731_create_jenis_identitas_table', 8);
INSERT INTO `migrations` VALUES (19, '2022_09_22_134030_add_column_to_pasien', 9);
INSERT INTO `migrations` VALUES (20, '2022_09_22_135131_create_kunjungans_table', 9);
INSERT INTO `migrations` VALUES (21, '2022_09_22_143500_add_column_to_pasien', 10);
INSERT INTO `migrations` VALUES (22, '2022_09_27_085022_create_polis_table', 11);
INSERT INTO `migrations` VALUES (23, '2022_09_27_100546_add_column_to_kunjungans', 12);
INSERT INTO `migrations` VALUES (26, '2022_09_27_113725_add_column_to_kunjungans', 13);
INSERT INTO `migrations` VALUES (28, '2022_09_29_094324_add_column_to_kunjungan', 14);
INSERT INTO `migrations` VALUES (29, '2022_09_29_140837_add_column_to_menus', 15);
INSERT INTO `migrations` VALUES (30, '2022_09_29_154358_create_diagnosas_table', 16);
INSERT INTO `migrations` VALUES (31, '2022_10_04_085614_create_polis_table', 17);
INSERT INTO `migrations` VALUES (32, '2022_10_04_091353_add_column_to_kunjungans', 18);
INSERT INTO `migrations` VALUES (35, '2022_10_04_093436_add_column_to_pasiens', 19);
INSERT INTO `migrations` VALUES (36, '2022_10_04_144517_add_column_to_diagnosas', 20);
INSERT INTO `migrations` VALUES (46, '2022_10_05_090355_create_medikamentosas_table', 21);
INSERT INTO `migrations` VALUES (47, '2022_10_05_090654_create_tindakans_table', 21);
INSERT INTO `migrations` VALUES (48, '2022_10_05_092604_create_satuans_table', 21);
INSERT INTO `migrations` VALUES (52, '2022_10_06_090529_create_medikamentosa_pasiens_table', 22);
INSERT INTO `migrations` VALUES (53, '2022_10_06_091053_add_column_to_pasien', 22);
INSERT INTO `migrations` VALUES (54, '2022_10_06_091108_add_column_to_kunjungan', 22);
INSERT INTO `migrations` VALUES (55, '2022_10_14_160428_change_column_to_kunjungan', 23);
INSERT INTO `migrations` VALUES (58, '2022_10_19_154438_create_pemeriksaan_gigis_table', 24);
INSERT INTO `migrations` VALUES (59, '2022_11_28_104951_change_column_kunjungan', 25);
INSERT INTO `migrations` VALUES (60, '2022_11_28_110111_create_kontrol_informasi_obats_table', 26);
INSERT INTO `migrations` VALUES (61, '2022_11_28_153117_add_column_to_kunjungans', 26);
INSERT INTO `migrations` VALUES (62, '2022_11_29_160014_add_column_to_kunjungans', 27);
INSERT INTO `migrations` VALUES (63, '2022_12_02_141901_add_column_to_operators', 28);
INSERT INTO `migrations` VALUES (64, '2022_12_02_144649_create_activity_log_table', 29);
INSERT INTO `migrations` VALUES (65, '2022_12_02_144650_add_event_column_to_activity_log_table', 29);
INSERT INTO `migrations` VALUES (66, '2022_12_02_144651_add_batch_uuid_column_to_activity_log_table', 29);
INSERT INTO `migrations` VALUES (67, '2022_12_05_092143_create_pekerjaans_table', 30);
INSERT INTO `migrations` VALUES (68, '2022_12_05_093554_add_column_to_pasiens', 31);
INSERT INTO `migrations` VALUES (69, '2022_12_05_113329_add_c_olumn_to_kunjungans', 32);

-- ----------------------------
-- Table structure for model_has_permissions
-- ----------------------------
DROP TABLE IF EXISTS `model_has_permissions`;
CREATE TABLE `model_has_permissions`  (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`, `model_id`, `model_type`) USING BTREE,
  INDEX `model_has_permissions_model_id_model_type_index`(`model_id`, `model_type`) USING BTREE,
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of model_has_permissions
-- ----------------------------

-- ----------------------------
-- Table structure for model_has_roles
-- ----------------------------
DROP TABLE IF EXISTS `model_has_roles`;
CREATE TABLE `model_has_roles`  (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  PRIMARY KEY (`role_id`, `model_id`, `model_type`) USING BTREE,
  INDEX `model_has_roles_model_id_model_type_index`(`model_id`, `model_type`) USING BTREE,
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of model_has_roles
-- ----------------------------
INSERT INTO `model_has_roles` VALUES (1, 'App\\Models\\Operator', 1);
INSERT INTO `model_has_roles` VALUES (1, 'App\\Models\\Operator', 2);
INSERT INTO `model_has_roles` VALUES (6, 'App\\Models\\Operator', 3);
INSERT INTO `model_has_roles` VALUES (2, 'App\\Models\\Operator', 4);
INSERT INTO `model_has_roles` VALUES (7, 'App\\Models\\Operator', 5);
INSERT INTO `model_has_roles` VALUES (5, 'App\\Models\\Operator', 6);
INSERT INTO `model_has_roles` VALUES (5, 'App\\Models\\Operator', 7);
INSERT INTO `model_has_roles` VALUES (5, 'App\\Models\\Operator', 8);
INSERT INTO `model_has_roles` VALUES (8, 'App\\Models\\Operator', 9);
INSERT INTO `model_has_roles` VALUES (9, 'App\\Models\\Operator', 10);
INSERT INTO `model_has_roles` VALUES (2, 'App\\Models\\Operator', 11);
INSERT INTO `model_has_roles` VALUES (2, 'App\\Models\\Operator', 12);
INSERT INTO `model_has_roles` VALUES (7, 'App\\Models\\Operator', 13);
INSERT INTO `model_has_roles` VALUES (2, 'App\\Models\\Operator', 14);
INSERT INTO `model_has_roles` VALUES (6, 'App\\Models\\Operator', 15);

-- ----------------------------
-- Table structure for operators
-- ----------------------------
DROP TABLE IF EXISTS `operators`;
CREATE TABLE `operators`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nik` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `password` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `session` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `login_terakhir` datetime NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of operators
-- ----------------------------
INSERT INTO `operators` VALUES (1, 'A210468', 'WAHYU ZAENUDDIN MUNAJAT, S.T.', '$2y$10$4mepwsawS.6KSjueWalBwuSJTxvKJ6Kpv2GHvkxeGKvhkkNg1dsU6', NULL, NULL, NULL, '2022-09-20 10:18:46', '2022-09-20 10:18:46');
INSERT INTO `operators` VALUES (2, 'A190438', 'HAMID FADHILAH, S.KOM.', '', NULL, NULL, NULL, '2022-09-20 10:26:13', '2022-09-20 10:26:13');
INSERT INTO `operators` VALUES (3, 'A160372', 'GITA MUSTIKA, S.KOM', '$2y$10$BVdlWcdK0x9SLyumB/htOO91kmYp4P4AQ7yCXoJ9PRKJ4y/STdofW', NULL, NULL, NULL, '2022-09-20 13:32:28', '2022-09-29 13:21:19');
INSERT INTO `operators` VALUES (4, 'D070451', 'FAJAR AWALIA YULIANTO, DR., M.EPID.', '$2y$10$LyZ9VpF0.G13tzvw6bruv.WZxvCmcoF4bva1Vm3c7t8xTFC8XExZC', NULL, NULL, NULL, '2022-10-05 14:34:50', '2022-10-05 14:34:50');
INSERT INTO `operators` VALUES (5, 'A180406', 'DRG. DIANA ROSMAYANTI, M.MRS', '$2y$10$tQjEh61aSfOaRgOC2/RYj.QnoFcJY02iPMEfLKsvvG8B0XhSM31nq', NULL, NULL, NULL, '2022-10-20 14:28:07', '2022-10-20 14:28:07');
INSERT INTO `operators` VALUES (6, 'A140310', 'ROPI YANTI, AMKG', NULL, NULL, NULL, NULL, '2022-10-20 16:14:33', '2022-10-20 16:14:33');
INSERT INTO `operators` VALUES (7, 'A110259', 'ASIH ANI SUMARMI, A.MD. KEP', '$2y$10$OJOm0fzux0Bf4CeUFynPu.r7N0NqFYftdt/bDsu.oombwm5BzxOyK', NULL, NULL, NULL, '2022-10-20 16:15:10', '2022-10-20 16:15:10');
INSERT INTO `operators` VALUES (8, 'A180404', 'EKA KURNIAWATI, A.MD.KEP.', NULL, NULL, NULL, NULL, '2022-10-20 16:15:47', '2022-10-20 16:15:47');
INSERT INTO `operators` VALUES (9, 'A140311', 'LIA YULIANTI KURNIA,AMD.FARM', NULL, NULL, NULL, NULL, '2022-12-02 08:45:17', '2022-12-02 08:45:17');
INSERT INTO `operators` VALUES (10, 'A180402', 'Neneng Nuraini Rohmah, A.Md.Keb', NULL, NULL, NULL, NULL, '2022-12-02 10:47:05', '2022-12-02 10:47:05');
INSERT INTO `operators` VALUES (11, '3273185808890003', 'Amelia Dwi Heryani, dr.', '$2y$10$4mepwsawS.6KSjueWalBwuSJTxvKJ6Kpv2GHvkxeGKvhkkNg1dsU6', NULL, NULL, NULL, NULL, '2022-12-02 14:34:01');
INSERT INTO `operators` VALUES (12, '3273017001770002', 'Ani Rohaeni, dr.', '$2y$10$4mepwsawS.6KSjueWalBwuSJTxvKJ6Kpv2GHvkxeGKvhkkNg1dsU6', NULL, NULL, NULL, NULL, '2022-12-02 14:32:27');
INSERT INTO `operators` VALUES (13, '3273064903810003', 'Anisa Maya K, drg.Sp.KGA', NULL, NULL, NULL, NULL, NULL, '2022-12-02 14:33:18');
INSERT INTO `operators` VALUES (14, '3277015610850004', 'Eva Rianti Indrasari, dr.', '$2y$10$4mepwsawS.6KSjueWalBwuSJTxvKJ6Kpv2GHvkxeGKvhkkNg1dsU6', NULL, NULL, NULL, NULL, '2022-12-02 14:34:28');
INSERT INTO `operators` VALUES (15, 'A180403', NULL, NULL, NULL, NULL, NULL, '2022-12-05 13:29:48', '2022-12-05 13:29:48');

-- ----------------------------
-- Table structure for pasiens
-- ----------------------------
DROP TABLE IF EXISTS `pasiens`;
CREATE TABLE `pasiens`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `no_rm` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_pegawai` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `nama_pasien` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kontak` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `alamat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tanggal_lahir` date NULL DEFAULT NULL,
  `berat_badan` decimal(5, 2) NULL DEFAULT NULL,
  `hubungan_keluarga_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `jenis_kelamin` enum('L','P') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `fakultas_unit_id` bigint(20) UNSIGNED NOT NULL,
  `pekerjaan_id` bigint(20) UNSIGNED NOT NULL,
  `jenis_identitas_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_identitas` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `no_bpjs` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `pasiens_no_rm_unique`(`no_rm`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1676 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pasiens
-- ----------------------------
INSERT INTO `pasiens` VALUES (1, '000001', NULL, 'FARHAN NUR ALIM', '123', '321', '2002-07-07', NULL, NULL, 'L', 2, 3, '4', NULL, NULL, NULL, '2022-12-05 10:20:24');
INSERT INTO `pasiens` VALUES (2, '000002', NULL, 'RADEN SELLY GUNARIANI', NULL, 'KOMP. UNISBA V. 89 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1996-12-31', NULL, NULL, NULL, 0, 0, '4', '3203077112960002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (3, '000003', NULL, 'BERNADETH TJHANG JAUW', NULL, 'JL.PROGO NO.23 RT 4 RW 7 CITARUM BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1962-06-12', NULL, NULL, NULL, 0, 0, '4', '3273094612620001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (4, '000004', NULL, 'MIA VERAWATI', NULL, 'JL.PELESIRAN VI NO.32/25 RT 3 RW 6 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1981-11-21', NULL, NULL, NULL, 0, 0, '4', '3273096111810003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (5, '000005', NULL, 'IWAN SETIAWAN', NULL, 'KP.MEKARSARI RT 1 RW 13 MANGUNJAYA ARJASARI BANDUNG JAWA BARAT', '1981-05-11', NULL, NULL, NULL, 0, 0, '4', '3204380511820002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (6, '000006', NULL, 'HILMAN', NULL, 'KP KARANGGANTUNGAN RT 4 RW 1 KARANGMUKTI SALAWU TASIKMALAYA JAWA BARAT', '1997-01-28', NULL, NULL, NULL, 0, 0, '4', '3206142801970002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (7, '000007', NULL, 'WAHIDIN', NULL, 'GG.BUKIT HEGAR DALAM NO.50 RT 2 RW 1 HEGARMANAH CIDADAP KOTA BANDUNG JAWA BARAT', '1980-10-03', NULL, NULL, NULL, 0, 0, '4', '3209341003800003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (8, '000008', NULL, 'NINA FITRIANA', NULL, 'KP. NANGEWER RT 1 RW 2 CIJENGKOL CILOGRANG LEBAK BANTEN', '1992-12-23', NULL, NULL, NULL, 0, 0, '4', '3602206312920001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (9, '000009', NULL, 'RIYANTI', NULL, 'JL.ASEP BERLIAN GG.WARGA BAKTI  RT 4 RW 5 CIKUTRA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1995-06-11', NULL, NULL, NULL, 0, 0, '4', '3273144611950002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (10, '000010', NULL, 'DODDY ARITIAWARMAN', NULL, 'JL.CIHAPIT NO.9 RT 4 RW 1 CIHAPIT BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1982-12-08', NULL, NULL, NULL, 0, 0, '4', '3276041208820005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (11, '000011', NULL, 'MELIA FITRI IRAWAN', NULL, 'KABUPATEN AGAM', '2000-08-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (12, '000012', NULL, 'DANTE DARMAWANGSA', NULL, 'JL.VILLA ASRI SELATAN NO.6/E-7 - KOMP.BUMI ASRI III RT 7 RW 10 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1985-10-11', NULL, NULL, NULL, 0, 0, '4', '3273141011030005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (13, '000013', NULL, 'PARHAN MUNTAFA', NULL, NULL, '1999-08-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (14, '000014', NULL, 'IIN KODRIANI', NULL, 'KP. KAUM RT 5 RW 7 CILILIN CILILIN BANDUNG BARAT JAWA BARAT', '1969-06-06', NULL, NULL, NULL, 0, 0, '4', '3273164606690012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (15, '000015', NULL, 'DAUD', NULL, 'DSN. GUDANG RT 3 RW 2 GUDANG TANJUNGSARI SUMEDANG JAWA BARAT', '1962-10-12', NULL, NULL, NULL, 0, 0, '4', '3211111012620003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (16, '000016', NULL, 'ARTI NURANI HANDAYANI', NULL, 'JL. YOS SUDARSO NO. 30 RT 3 RW 15 SAYANG CIANJUR CIANJUR JAWA BARAT', '1994-09-04', NULL, NULL, NULL, 0, 0, '4', '3203014904940005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (17, '000017', NULL, 'SHEILA INDAH PERMATASARI', NULL, 'JL. CIPACING NO. 36A RT 02 RW 02 SUMEDANG', '2000-03-29', NULL, NULL, NULL, 0, 0, '4', '320307713960017', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (18, '000018', NULL, 'ESTI FITRIANA', NULL, 'PENARIK SP I KABUPATEN MUKO  MUKO', '2000-07-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (19, '000019', NULL, 'DIAN NUR SEPTIANI', NULL, 'DS. TAMBAK SARI KEC. KEDUGREJA CILACAP', '1998-02-09', NULL, NULL, NULL, 0, 0, '4', '320307719960019', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (20, '000020', NULL, 'DIAH INDIANI', NULL, 'JL.CIHAMPELAS NO.33/35-B RT 1 RW 4 CIPAGANTI COBLONG KOTA BANDUNG JAWA BARAT', '1999-11-20', NULL, NULL, NULL, 0, 0, '4', '3273026011990005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (21, '000021', NULL, 'MUHAMMAD FAUZAN NAJIEH', NULL, 'KOMP. UNISBA JL. UNISBA VII NO .286 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1997-12-04', NULL, NULL, NULL, 0, 0, '4', '3204061204970004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (22, '000022', NULL, 'IPUNG HERI PURWANTO', NULL, 'KP.SEKEJULANG NO.223 RT 1 RW 2 CIUMBULEUIT CIDADAP KOTA BANDUNG JAWA BARAT', '1986-10-20', NULL, NULL, NULL, 0, 0, '4', '3204052010860001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (23, '000023', NULL, 'ANDHIKA RYANDI', NULL, 'JL. CIGADUNG RAYA BARAT NO. 176', '2001-05-17', NULL, NULL, NULL, 0, 0, '4', '320307715960023', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (24, '000024', NULL, 'KENIA WULANDARI', NULL, 'JL.DAGO POJOK GG.ABAH MURTA NO.19/161-B RT 3 RW 3 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1996-03-15', NULL, NULL, NULL, 0, 0, '4', '3206025503960008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (25, '000025', NULL, 'MOCHAMAD ICHSAN', NULL, 'JL.LM.NURTANIO NO.38 RT 1 RW 2 GARUDA ANDIR KOTA BANDUNG JAWA BARAT', '1969-07-11', NULL, NULL, NULL, 0, 0, '4', '3273050711690002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (26, '000026', NULL, 'SHEZI SHIDQIA ANNISA IRAWAN', NULL, 'JL.CIBARENGKOK NO. 11 RT 2 RW 6 SUKABUNGAH SUKAJADI KOTA BANDUNG JAWA BARAT', '2019-12-13', NULL, NULL, NULL, 0, 0, '4', '3273075312190002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (27, '000027', NULL, 'VICKY APRILLIA DWI FALSANNE', NULL, 'KOMP. BUMI ASRI MEKARRAHAYU, BLOK. I C. 27 / 50 RT 6 RW 13 MEKARRAHAYU MARGAASIH BANDUNG JAWA BARAT', '1996-04-20', NULL, NULL, NULL, 0, 0, '4', '3204106004960001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (28, '000028', NULL, 'BAGUS NURCAHYA', NULL, 'KOMP. UNISBA V. 89 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1989-10-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (29, '000029', NULL, 'YUNITA EKARANI', NULL, 'JL.PELESIRAN NO.73 RT 3 RW 6 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1985-06-25', NULL, NULL, NULL, 0, 0, '4', '3273096506850001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (30, '000030', NULL, 'DWI UFA PUTRI', NULL, 'BUMI PARKEN BLOK M-4 NO.08 RT 4 RW 6 PANANJUNG CANGKUANG BANDUNG JAWA BARAT', '1996-12-23', NULL, NULL, NULL, 0, 0, '4', '3213036312960017', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (31, '000031', NULL, 'ERNAWATI INTAN AMILIA', NULL, 'PANCUR TOWER II RT 4 RW 11 DURIANGKANG SEI BEDUK KOTA BATAM KEPULAUAN RIAU', '2000-10-10', NULL, NULL, NULL, 0, 0, '4', '2171075010009003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (32, '000032', NULL, 'RESTU ALHAKIM SANTOSA', NULL, NULL, '2017-06-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (33, '000033', NULL, 'DANDY SANTOSA', NULL, NULL, '1982-01-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (34, '000034', NULL, 'FAJAR AJI PAMUNGKAS', NULL, 'PERUM BUMI ASRI NO. E 11 RT 2 RW 10 TANGSIMEKAR PASEH BANDUNG JAWA BARAT', '1999-08-09', NULL, NULL, NULL, 0, 0, '4', '3273220809990003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (35, '000035', NULL, 'SILVIANA DIAH M', NULL, 'PANDEGLANG', '2000-03-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (36, '000036', NULL, 'REZZA NUGRAHA MULYAWAN', NULL, 'JL.BABAKAN SARI RT 1 RW 14 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1991-06-01', NULL, NULL, NULL, 0, 0, '4', '3273160601910005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (37, '000037', NULL, 'HENDI HERYANA', NULL, 'KP. CISAGATAN RT 1 RW 8 MEKARLAKSANA CIKANCUNG BANDUNG JAWA BARAT', '1990-05-21', NULL, NULL, NULL, 0, 0, '4', '3207332105900001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (38, '000038', NULL, 'EL TJALALUDDIN RUMI', NULL, 'CIJAMBE WETAN RT 6 RW 10 CIGENDING UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '2013-09-27', NULL, NULL, NULL, 0, 0, '4', '3273260270130002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (39, '000039', NULL, 'TINA SARIDEWI', NULL, 'CIJERAH 2 BLOK 7 NO 32 RT 2 RW 12 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1992-03-06', NULL, NULL, NULL, 0, 0, '4', '3211114306920006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (40, '000040', NULL, 'ECHA SURYA SUKMA', NULL, 'JL.JATAYU II NO.28/72 RT 1 RW 8 HUSEIN SASTRANEGARA CICENDO KOTA BANDUNG JAWA BARAT', '1992-10-12', NULL, NULL, NULL, 0, 0, '4', '3273065012920001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (41, '000041', NULL, 'NISA ANNISA KUSLIYANI', NULL, 'JL.JATAYU II NO.28/72 RT 1 RW 8 HUSEIN SASTRANEGARA CICENDO KOTA BANDUNG JAWA BARAT', '1983-07-16', NULL, NULL, NULL, 0, 0, '4', '3273065607830001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (42, '000042', NULL, 'MIFTAH FAUZI', NULL, 'SUKAKARYA RT 7 RW 12 CICAHEUM KIARACONDONG KOTA BANDUNG JAWA BARAT', '1993-10-17', NULL, NULL, NULL, 0, 0, '4', '3273161710930002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (43, '000043', NULL, 'BUDIMAN', NULL, 'JL.ARJUNA NO.66B RT 1 RW 8 ARJUNA CICENDO KOTA BANDUNG JAWA BARAT', '1975-06-24', NULL, NULL, NULL, 0, 0, '4', '3273062406750006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (44, '000044', NULL, 'RABBANI HAFIZH HABIBULMALIK', NULL, 'JL.ARJUNA NO.66B RT 1 RW 8 ARJUNA CICENDO KOTA BANDUNG JAWA BARAT', '2008-08-30', NULL, NULL, NULL, 0, 0, '4', '3273063008080003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (45, '000045', NULL, 'YANI LUKMAYANI', NULL, 'JL.PARASITOLOGI NO.20 RT 2 RW 7 CIGADUNG CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1981-03-12', NULL, NULL, NULL, 0, 0, '4', '3273184312810004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (46, '000046', NULL, 'ZAKY NOER RACHMATULLAH', NULL, 'MELONG RT 5 RW 29 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1989-03-12', NULL, NULL, NULL, 0, 0, '4', '3273060312890001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (47, '000047', NULL, 'NENDAH', NULL, 'JL. INHOFTHANK GG.PERIKANAN II NO.220 RT 4 RW 5 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '1978-07-16', NULL, NULL, NULL, 0, 0, '4', '3207075607780003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (48, '000048', NULL, 'MOHAMAD SUBUR DRAJAT', NULL, 'JL.PAPANGGUNGAN NO.90 RT 5 RW 9 KEBON KANGKUNG KIARACONDONG KOTA BANDUNG JAWA BARAT', '1967-10-27', NULL, NULL, NULL, 0, 0, '4', '3273162710670008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (49, '000049', NULL, 'AYIP SAIFUL BAHRI', NULL, 'JL. UNISBA VII NO.181 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1967-04-21', NULL, NULL, NULL, 0, 0, '4', '3204062104670002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (50, '000050', NULL, 'NENENG NURLAILI WANGI', NULL, 'JL.ARIA TIMUR XII NO.9 RT 3 RW 10 CIPAMOKOLAN RANCASARI KOTA BANDUNG JAWA BARAT', '1970-04-11', NULL, NULL, NULL, 0, 0, '4', '3273234411710002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (51, '000051', NULL, 'MINTARSIH', NULL, 'GG.NANGKASUNI NO.16/24-A RT 2 RW 18 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1953-03-21', NULL, NULL, NULL, 0, 0, '4', '3273096103530001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (52, '000052', NULL, 'MUHAMMAD ZAKI FADHILAN BURHANUDIN', NULL, 'JL.CISITU INDAH VI NO.196 RT 6 RW 4 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2004-12-18', NULL, NULL, NULL, 0, 0, '4', '3273021812040001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (53, '000053', NULL, 'LULU MUMTAZ', NULL, 'JL. UNISBA VII NO.181 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2002-01-21', NULL, NULL, NULL, 0, 0, '4', '3204066101020003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (54, '000054', NULL, 'KHANSA ZAHRATUSITA', NULL, 'CLUSTER PESONA CIHANJUANG 4 NO.10 RT 5 RW 5 CIHANJUANG PARONGPONG BANDUNG BARAT JAWA BARAT', '2018-04-15', NULL, NULL, NULL, 0, 0, '4', '3209195504180002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (55, '000055', NULL, 'EVI LAILIYAH', NULL, 'CLUSTER PESONA CIHANJUANG 4 NO.10 RT 5 RW 5 CIHANJUANG PARONGPONG BANDUNG BARAT JAWA BARAT', '1988-06-07', NULL, NULL, NULL, 0, 0, '4', '3209194607880007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (56, '000056', NULL, 'IBNU AMAL FADHILAH', NULL, 'JL. CIMANGGU PERIKANAN NO. 21 KOTA BOGOR', '2000-12-07', NULL, NULL, NULL, 0, 0, '4', '320307717960056', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (57, '000057', NULL, 'RIZAL SANI', NULL, 'JL. HOLTIKULTURA NO. 24 08/15 Ngamprah Bandung Barat', '1960-07-01', NULL, NULL, NULL, 0, 0, '4', '3217060701600001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (58, '000058', NULL, 'DIAN WIDYA PUTRI', NULL, 'JL.IR.H.JUANDA GG.WARDIA NO.26 RT 7 RW 9 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1983-09-04', NULL, NULL, NULL, 0, 0, '4', '1371094904830004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (59, '000059', NULL, 'NURUL TRESNASARI', NULL, 'PERUM CIAMPEL INDAH NO 122 RT 3 RW 8 LAKSANAMEKAR PADALARANG BANDUNG BARAT JAWA BARAT', '1985-05-10', NULL, NULL, NULL, 0, 0, '4', '3217084510850045', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (60, '000060', NULL, 'CAKRA BUANA', NULL, 'SOS KINDERDORF RT 1 RW 7 LEMBANG LEMBANG BANDUNG BARAT JAWA BARAT', '2009-12-17', NULL, NULL, NULL, 0, 0, '4', '3217011712090001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (61, '000061', NULL, 'YUCKY ARDIANSYAH', NULL, 'KP SEKEAWI RT 3 RW 3 SUKAMENAK MARGAHAYU BANDUNG JAWA BARAT', '1990-07-17', NULL, NULL, NULL, 0, 0, '4', '3204091707900003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (62, '000062', NULL, 'FARAH TALITHA NAWIRYASA', NULL, 'PULUNG KENCANA RT 2 RW 3 PULUNG KENCANA TULANG BAWANG TENGAH TULANG BAWANG BARAT LAMPUNG', '2000-03-08', NULL, NULL, NULL, 0, 0, '4', '1812014308000003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (63, '000063', NULL, 'FADEL NIDIATAMA RACHMAN', NULL, 'JL.PARAKAN RESIK NO.16 RT 1 RW 2 BATUNUNGGAL BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1999-07-12', NULL, NULL, NULL, 0, 0, '4', '3273220712990001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (64, '000064', NULL, 'LINDA WARDANI', NULL, 'KOMPLEK BANYU BIRU BLOK G NO. 4 RT 4 RW 10 MEKARMULYA RANCASARI KOTA BANDUNG JAWA BARAT', '2001-06-29', NULL, NULL, NULL, 0, 0, '4', '3273236906010003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (65, '000065', NULL, 'DADAN MUKHSIN MOECHLIS M.', NULL, 'JL.H.MOCH.MESRI NO.38H RT 5 RW 6 PASIRKALIKI CICENDO KOTA BANDUNG JAWA BARAT', '1973-11-10', NULL, NULL, NULL, 0, 0, '4', '3273061110730007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (66, '000066', NULL, 'NADIRA HASNA', NULL, 'JL.H.MOCH.MESRI NO.38H RT 5 RW 6 PASIRKALIKI CICENDO KOTA BANDUNG JAWA BARAT', '2006-08-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (67, '000067', NULL, 'ATTY SOFIYANTY', NULL, 'KOMPLEK GRIYA BANDUNG ASRI I BLOK D. 243 RT 4 RW 14 BOJONGSOANG BOJONGSOANG BANDUNG JAWA BARAT', '1987-02-20', NULL, NULL, NULL, 0, 0, '4', '3204066002870003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (68, '000068', NULL, 'SRI POEDJIASTOETI', NULL, 'DEPOK GRIYA ASRI BLOK E1-14 RT 12 RW 24 MEKAR JAYA SUKMAJAYA KOTA DEPOK JAWA BARAT', '1966-11-25', NULL, NULL, NULL, 0, 0, '4', '3273096511660005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (69, '000069', NULL, 'NIA KURNIATI SYAM', NULL, 'KOMP. UNISBA JL. UNISBA RAYA NO. 117 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1966-04-13', NULL, NULL, NULL, 0, 0, '4', '3204065304660001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (70, '000070', NULL, 'VANIA MAOVANGI DAY', NULL, 'KOMP. UNISBA JL. UNISBA RAYA NO. 117 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1999-09-22', NULL, NULL, NULL, 0, 0, '4', '3204032040664099', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (71, '000071', NULL, 'M JIBRAL DAY', NULL, 'KOMP. UNISBA JL. UNISBA RAYA NO. 117 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1992-12-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (72, '000072', NULL, 'OOM ROHMAH', NULL, 'PERUM UNISBA JL. UNISBA IV NO. 73 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1970-02-06', NULL, NULL, NULL, 0, 0, '4', '3204064206700002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (73, '000073', NULL, 'MUHAMMAD ZAKARIA', NULL, 'JL.CIMUNCANG NO.14 RT 1 RW 6 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1984-02-07', NULL, NULL, NULL, 0, 0, '4', '3273140207840005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (74, '000074', NULL, 'NANA MULYANA', NULL, 'JL.SINDANG SIRNA II NO.19 RT 6 RW 6 GEGERKALONG SUKASARI KOTA BANDUNG JAWA BARAT', '1970-12-06', NULL, NULL, NULL, 0, 0, '4', '3273091206700004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (75, '000075', NULL, 'GINAYYA CAHYA RAHMANI', NULL, 'KOMPLEK PERUM UNISBA JL. UNISBA RAYA NO.164 RT.04 RW.12 DS. MANDALA MEKAR KEC.CIMENYAN  BANDUNG', '2004-02-02', NULL, NULL, NULL, 0, 0, '4', '320307712960075', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (76, '000076', NULL, 'IYAN DERMAWAN', NULL, 'TAMAN KEBALEN INDAH BLOK M4 NO 29 RT 1 RW 27 KEBALEN BABELAN BEKASI JAWA BARAT', '1976-02-10', NULL, NULL, NULL, 0, 0, '4', '3216020210760015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (77, '000077', NULL, 'MAMAN ABDURAHMAN', NULL, 'GG. PERIKANAN II RT 5 RW 4 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '1948-07-08', NULL, NULL, NULL, 0, 0, '4', '3273100708480003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (78, '000078', NULL, 'LUTFI ANGGITA', NULL, 'KP. WARUNG PEUTEUY RT 6 RW 6 PANENJOAN CICALENGKA BANDUNG JAWA BARAT', '2003-08-02', NULL, NULL, NULL, 0, 0, '4', '3204254802030001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (79, '000079', NULL, 'ASEP JAENUDIN', NULL, 'GG.CIROYOM IV NO.250/78 RT 2 RW 8 CIROYOM ANDIR KOTA BANDUNG JAWA BARAT', '1975-10-29', NULL, NULL, NULL, 0, 0, '4', '3273062910760013', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (80, '000080', NULL, 'SILVYA RAHMATIARA PUTRI', NULL, 'JL. TAN MALAKA KEC. GUNUANG OMEH KAB. LIMA PULUH', '2001-11-06', NULL, NULL, NULL, 0, 0, '4', '320307716960080', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (81, '000081', NULL, 'MUHAMMAD ARKHAN FIRZATULLAH', NULL, 'JL.MERDEKA NO.22 RT 2 RW 6 BABAKAN CIAMIS SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '2013-10-19', NULL, NULL, NULL, 0, 0, '4', '3205121910130004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (82, '000082', NULL, 'ATIH ROHAETI DARIAH', NULL, 'SOS KINDERDORF RT 1 RW 7 LEMBANG LEMBANG BANDUNG BARAT JAWA BARAT', '1968-02-03', NULL, NULL, NULL, 0, 0, '4', '3217014203680006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (83, '000083', NULL, 'TATI SUHARTATI', NULL, 'JL.TAMANSARI ATAS NO.59/59 RT 2 RW 14 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1973-03-15', NULL, NULL, NULL, 0, 0, '4', '3273095503730002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (84, '000084', NULL, 'DJUANDA', NULL, 'JL.TAMANSARI ATAS NO.59/59 RT 2 RW 14 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1967-04-05', NULL, NULL, NULL, 0, 0, '4', '3273090405670003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (85, '000085', NULL, 'SUSILO SETIYAWAN', NULL, 'GG. PERIKANAN II RT 4 RW 5 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '1974-10-11', NULL, NULL, NULL, 0, 0, '4', '3204071011740006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (86, '000086', NULL, 'TATI SURYATI', NULL, 'JL.DAGO POJOK NO.23/59-D RT 5 RW 5 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1958-01-08', NULL, NULL, NULL, 0, 0, '4', '3273024108580007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (87, '000087', NULL, 'RYAN HARDI', NULL, 'BUNISARI KULON 49 RT 5 RW 6 NGAMPRAH BANDUNG BARAT', '1992-06-16', NULL, NULL, NULL, 0, 0, '4', '3217061606920001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (88, '000088', NULL, 'ASYRAF QAYTBAY ARDIANSYAH', NULL, 'JL.TUBAGUS ISMAIL VIII NO.50 KAV 3 RT 2 RW 10 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2017-02-14', NULL, NULL, NULL, 0, 0, '4', '3273021402170003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (89, '000089', NULL, 'WIDANINGRUM', NULL, 'KOMP. UNISBA NO. 2 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1960-09-07', NULL, NULL, NULL, 0, 0, '4', '3204064907600002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (90, '000090', NULL, 'LIA NURIYAENI', NULL, 'KP SEKEHONJE RT 2 RW 13 GIRIMEKAR CILENGKRANG BANDUNG JAWA BARAT', '1995-02-13', NULL, NULL, NULL, 0, 0, '4', '3207065302950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (91, '000091', NULL, 'SALSABILA MESSA', NULL, NULL, '2003-09-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (92, '000092', NULL, 'DIVA RACHMADITA', NULL, 'JL. TUBAGUS ISMAIL NO. 75', '2000-01-13', NULL, NULL, NULL, 0, 0, '4', '320307711960092', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (93, '000093', NULL, 'EKO DJUNI PRIHASTUTI', NULL, 'JL. UNISBA NO. 113 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1964-06-16', NULL, NULL, NULL, 0, 0, '4', '3204065606640003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (94, '000094', NULL, 'WARIMIN', NULL, 'KOMP.UNISBA JLN.UNISBA III NO.32 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1972-05-07', NULL, NULL, NULL, 0, 0, '4', '3204060507720005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (95, '000095', NULL, 'VINA LISHUDAIFAH', NULL, 'KP SIMPANG RT 3 RW 16 PANUNDAAN CIWIDEY BANDUNG JAWA BARAT', '1990-11-20', NULL, NULL, NULL, 0, 0, '4', '3204116011900001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (96, '000096', NULL, 'AAM WARMAN', NULL, 'DSN. GUDANG RT 3 RW 2 GUDANG TANJUNGSARI SUMEDANG JAWA BARAT', '1980-03-29', NULL, NULL, NULL, 0, 0, '4', '3211112903800007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (97, '000097', NULL, 'SHABRINA NUR S', NULL, 'JL. DEWI SARTIKA 97C', '2000-11-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (98, '000098', NULL, 'NIDA MUSLIHATUL UMAH', NULL, 'GG.IKHLAS NO.190/77 RT 1 RW 11 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1996-12-11', NULL, NULL, NULL, 0, 0, '4', '3214015211960003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (99, '000099', NULL, 'NURRAHMAWATI', NULL, 'GRIYA BUKIT MAS D.3 NO.8 RT 5 RW 20 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '1959-12-09', NULL, NULL, NULL, 0, 0, '4', '3204065209590003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (100, '000100', NULL, 'JAJAT SUDRAJAT', NULL, 'JL. SUKARMA NO.234/198A RT 1 RW 3 BABAKAN ASIH BOJONGLOA KALER KOTA BANDUNG JAWA BARAT', '1965-10-04', NULL, NULL, NULL, 0, 0, '4', '3204141004650007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (101, '000101', NULL, 'PUTRI ANDRYANI', NULL, NULL, '2002-05-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (102, '000102', NULL, 'MILA PUTRI RIZKY', NULL, NULL, '2002-04-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (103, '000103', NULL, 'M. ROJI ISKANDAR', NULL, 'JL.SARI INDAH VI NO.1 RT 7 RW 12 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1955-12-03', NULL, NULL, NULL, 0, 0, '4', '3273161203550001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (104, '000104', NULL, 'FARAH AZZAHRA RACHMAN', NULL, 'JL.PARAKAN RESIK NO.16 RT 1 RW 2 BATUNUNGGAL BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '2006-01-02', NULL, NULL, NULL, 0, 0, '4', '3273224102060009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (105, '000105', NULL, 'DANI RACHMAN', NULL, 'JL.PARAKAN RESIK NO.16 RT 1 RW 2 BATUNUNGGAL BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1962-05-29', NULL, NULL, NULL, 0, 0, '4', '3273222905620002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (106, '000106', NULL, 'UJANG MULYANA', NULL, 'KP. SEKEGAWIR  RT 1 RW 23 CIMENYAN CIMENYAN BANDUNG JAWA BARAT', '1968-07-20', NULL, NULL, NULL, 0, 0, '4', '3204062007680004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (107, '000107', NULL, 'RATU FENICHAIRUNNISA', NULL, 'JL.TARUNA VI NO.19 RT 6 RW 2 PASIR ENDAH UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '1990-04-02', NULL, NULL, NULL, 0, 0, '4', '3173054402900003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (108, '000108', NULL, 'DIANA NISA MUBAROK', NULL, 'KP. PAROHAN 01/01', '1998-03-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (109, '000109', NULL, 'HANI BURHANUDIN', NULL, 'JL.CISITU INDAH VI NO.196 RT 6 RW 4 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1966-01-04', NULL, NULL, NULL, 0, 0, '4', '3273020104660007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (110, '000110', NULL, 'YAYAT DAYAT', NULL, 'KP. CIHARALANG RT 1 RW 3 MEKARSALUYU CIMENYAN BANDUNG JAWA BARAT', '1972-07-07', NULL, NULL, NULL, 0, 0, '4', '3204060707720013', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (111, '000111', NULL, 'AZARINE RAINA ERWITA PUTRI', NULL, 'JL. PERMANA BLK. E.6  NO.26 RT 5 RW 6 CITEUREUP CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '2001-03-15', NULL, NULL, NULL, 0, 0, '4', '3277035503010009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (112, '000112', NULL, 'YULIANI', NULL, 'KOMP.UNISBA JL.UNISBA II NO.100 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1969-07-14', NULL, NULL, NULL, 0, 0, '4', '3204065407690007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (113, '000113', NULL, 'VELDA VIOLETA AYULESTARI', NULL, 'JL. TERBANG LAYANG NO. 92 RT 5 RW 2 CISARANTEN ENDAH ARCAMANIK KOTA BANDUNG JAWA BARAT', '1998-10-30', NULL, NULL, NULL, 0, 0, '4', '3273247010980001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (114, '000114', NULL, 'DETI HERLINDA', NULL, 'JL. TERBANG LAYANG NO. 92 RT 5 RW 2 CISARANTEN ENDAH ARCAMANIK KOTA BANDUNG JAWA BARAT', '1961-05-15', NULL, NULL, NULL, 0, 0, '4', '3273245505610002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (115, '000115', NULL, 'SYAMSUL BACHRI DAY', NULL, 'KOMP. UNISBA JL. UNISBA RAYA NO. 117 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1963-03-03', NULL, NULL, NULL, 0, 0, '4', '3204060303630006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (116, '000116', NULL, 'AGUS TAUFIK', NULL, 'JL. TAMANSARI ATAS NO. 13A', '1981-08-13', NULL, NULL, NULL, 0, 0, '4', '320307718960016', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (117, '000117', NULL, 'NITA NOER APRIANTI', NULL, 'KOMP. PALEDANG INDAH BLOK U NO 10 RT 8 RW 11 BOJONGKUNCI PAMEUNGPEUK BANDUNG JAWA BARAT', '1977-08-05', NULL, NULL, NULL, 0, 0, '4', '3204144805770002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (118, '000118', NULL, 'LENNY OKTORINA', NULL, 'JL.SAMIAJI DLM I NO.94/66 RT 11 RW 5 ARJUNA CICENDO KOTA BANDUNG JAWA BARAT', '1982-08-10', NULL, NULL, NULL, 0, 0, '4', '3273064810820011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (119, '000119', NULL, 'ROBBY PRAYITNO', NULL, 'JL PARAKAN PANJANG RT 1 RW 2 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '1994-06-29', NULL, NULL, NULL, 0, 0, '4', '3204062906940004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (120, '000120', NULL, 'SATYA INDRA K', NULL, 'JL.SEKELOA SELATAN NO.18 RT 5 RW 15 LEBAK GEDE COBLONG KOTA BANDUNG JAWA BARAT', '1962-10-14', NULL, NULL, NULL, 0, 0, '4', '3273021410620002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (121, '000121', NULL, 'AYU DHILLA NURKHAMILAH', NULL, NULL, '2001-05-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (122, '000122', NULL, 'ADAM AFFAN', NULL, 'JL.SADANG LUHUR BLOK XIII NO.54 RT 1 RW 15 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2020-10-03', NULL, NULL, NULL, 0, 0, '4', '3273021003200003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (123, '000123', NULL, 'SINDI FEBRIANTI', NULL, 'CICARITA KABUPATEN BANDUNG BARAT', '2000-02-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (124, '000124', NULL, 'DIVNADYA AULIRA ZEIN', NULL, 'JL TAMANSARI BAWAH NO.31 RT 3 RW 20 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1998-10-07', NULL, NULL, NULL, 0, 0, '4', '3273255007980002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (125, '000125', NULL, 'RATU MAULIDAH FITRIYAH', NULL, 'MUARA ANGKE BLOK H3 SELATAN NO. 20', '2000-07-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (126, '000126', NULL, 'HERI', NULL, 'JL.TAMANSARI ATAS NO.27/59 GG.KARYA LAKSANA RT 3 RW 14 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1962-03-15', NULL, NULL, NULL, 0, 0, '4', '3273091503620001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (127, '000127', NULL, 'YASMIN NUR YULLIASTI', NULL, 'JL. KUBANGSARI VII NO. 54 SEKELOA BANDUNG', '2006-07-18', NULL, NULL, NULL, 0, 0, '4', '320307717960027', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (128, '000128', NULL, 'RISMA RISTIANI', NULL, 'KP. CIKADAWUNG RT 2 RW 4 MEKARASIH MALANGBONG GARUT JAWA BARAT', '1993-02-05', NULL, NULL, NULL, 0, 0, '4', '3205144205930001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (129, '000129', NULL, 'TITIN SUPRIHATIN', NULL, 'JL.TERS.KOPO BOJONG BUAH RT 2 RW 8 CILAMPENI KATAPANG BANDUNG JAWA BARAT', '1962-01-13', NULL, NULL, NULL, 0, 0, '4', '3204115301620001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (130, '000130', NULL, 'QIANA ADZKIYA', NULL, 'JL. YOS SUDARSO NO. 30 RT 3 RW 15 SAYANG CIANJUR CIANJUR JAWA BARAT', '2021-08-26', NULL, NULL, NULL, 0, 0, '4', '3203016608210003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (131, '000131', NULL, 'KIKI ZAKIAH', NULL, 'GRIYA BUKIT MAS II D1-5 RT 5 RW 20 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '1983-09-13', NULL, NULL, NULL, 0, 0, '4', '3204065309630001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (132, '000132', NULL, 'RESPITAWULAN', NULL, 'JL.BATU INDAH RAYA NO.48A RT 5 RW 3 BATUNUNGGAL BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1984-07-16', NULL, NULL, NULL, 0, 0, '4', '3273215607840005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (133, '000133', NULL, 'TIA MUTHIAH', NULL, 'SEKELIMUS VIII NO.15 RT 2 RW 6 BATUNUNGGAL BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1971-04-03', NULL, NULL, NULL, 0, 0, '4', '3273214403710001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (134, '000134', NULL, 'LASMANAH', NULL, 'JL.SARIMAS I NO.7 RT 2 RW 17 SUKAMISKIN ARCAMANIK KOTA BANDUNG JAWA BARAT', '1970-03-22', NULL, NULL, NULL, 0, 0, '4', '3273246203700002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (135, '000135', NULL, 'ALVY NABILAZZAHRA', NULL, 'JL. BARANANG SIANG CIBUNUT NO. 262/34B', '2001-12-08', NULL, NULL, NULL, 0, 0, '4', '320307718960035', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (136, '000136', NULL, 'RIDHA SYIFAYANTI', NULL, 'JL.CIMUNCANG NO.13 RT 1 RW 6 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1993-05-21', NULL, NULL, NULL, 0, 0, '4', '3273146105930001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (137, '000137', NULL, 'JULIAN KEMAL RASYID', NULL, 'JL.WASTUKENCANA GG.NANGKASUNI NO.16/24A RT 2 RW 18 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2020-07-26', NULL, NULL, NULL, 0, 0, '4', '3273092607200001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (138, '000138', NULL, 'MAKMUROH SRI RAHAYU', NULL, 'JL.GOLF I/B-7 RT 4 RW 11 CISARANTEN BINA HARAPAN ARCAMANIK KOTA BANDUNG JAWA BARAT', '1957-03-14', NULL, NULL, NULL, 0, 0, '4', '3273245403510003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (139, '000139', NULL, 'AFRA ABIDA ARDIANSYAH', NULL, 'JL.TUBAGUS ISMAIL VIII NO.50 KAV 3 RT 2 RW 10 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2018-12-25', NULL, NULL, NULL, 0, 0, '4', '3273026512180001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (140, '000140', NULL, 'ALFAREZEL KHAIRIY RAHMAT', NULL, 'JL.CIBEUNYING LANDEUH RT 7 RW 4 SUKALUYU CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '2020-02-14', NULL, NULL, NULL, 0, 0, '4', '3273181402200004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (141, '000141', NULL, 'RIZKA OKTAVIANTI', NULL, 'JL.KOL.M.HAIYAR NO.3 LK.IV RT 0 RW null TANGSI BINJAI KOTA KOTA BINJAI SUMATERA UTARA', '1999-10-24', NULL, NULL, NULL, 0, 0, '4', '1275026410990001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (142, '000142', NULL, 'AGHNIA NURAZIZAH', NULL, 'KP DEPOK RT 002 RW 012 MANGGUNGHARJA CIPARAY BANDUNG JAWA BARAT', '2000-07-12', NULL, NULL, NULL, 0, 0, '4', '3204295207000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (143, '000143', NULL, 'ARCHIE AULIA PUTRA EVATA', NULL, 'KOMP. MEGABRATA NO.95 RT 1 RW 11 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '2012-10-14', NULL, NULL, NULL, 0, 0, '4', '3273221410120003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (144, '000144', NULL, 'TAUFIK NUGRAHA', NULL, 'CIJERAH 2 BLOK 7 NO 32 RT 2 RW 12 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1988-02-13', NULL, NULL, NULL, 0, 0, '4', '3277011302880001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (145, '000145', NULL, 'TIKA DEWI LENGGANA', NULL, 'GG.BONGKARAN NO.349/25 RT 7 RW 15 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1994-02-03', NULL, NULL, NULL, 0, 0, '4', '3273094203940001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (146, '000146', NULL, 'ARIEF INDRA MUHARAM', NULL, 'GRIYA BUKIT MAS II BLOK D1 NO.10 RT 5 RW 20 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '1992-07-28', NULL, NULL, NULL, 0, 0, '4', '3204062807920003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (147, '000147', NULL, 'DENTY ROMINIKA', NULL, 'JL.LINGGAWASTU NO.305/25-A RT 5 RW 16 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1988-08-26', NULL, NULL, NULL, 0, 0, '4', '3273026608880001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (148, '000148', NULL, 'ENOK RAHAYU', NULL, 'JL PARAKAN PANJANG RT 1 RW 2 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '1972-02-20', NULL, NULL, NULL, 0, 0, '4', '3204066002720002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (149, '000149', NULL, 'ELY NURLAELY', NULL, 'JL. UNISBA RAYA NO.56 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1966-04-06', NULL, NULL, NULL, 0, 0, '4', '3204064406660004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (150, '000150', NULL, 'NUR MAULIDIA RUSMIATI', NULL, 'KP GEKBRONG BATAS RT 4 RW 3 CIKAHURIPAN GEKBRONG CIANJUR JAWA BARAT', '2001-06-28', NULL, NULL, NULL, 0, 0, '4', '3203026806010006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (151, '000151', NULL, 'IRVAN NUGRAHA', NULL, 'JL.SUKAMULYA RT 4 RW 10 KOPO BOJONGLOA KALER KOTA BANDUNG JAWA BARAT', '1986-08-11', NULL, NULL, NULL, 0, 0, '4', '3273040811860005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (152, '000152', NULL, 'NURFAHMIYATI', NULL, 'JL. KAUM NO. 136 RT 3 RW 2 JAYAGIRI LEMBANG BANDUNG BARAT JAWA BARAT', '1969-03-03', NULL, NULL, NULL, 0, 0, '4', '3217014303690011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (153, '000153', NULL, 'SANTI INDRA ASTUTI', NULL, 'JL. CIJAWURA INDAH IV NO. 12', '1970-08-15', NULL, NULL, NULL, 0, 0, '4', '3273225508700005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (154, '000154', NULL, 'A. ENDANG SUHENDAR', NULL, 'PERUMAHAN UNISBA NO.83 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1967-07-03', NULL, NULL, NULL, 0, 0, '4', '3204060703670002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (155, '000155', NULL, 'PRADINI SHULISTIYA', NULL, NULL, '2003-12-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (156, '000156', NULL, 'DESTI AYU SUCIAWATI', NULL, 'JL. TAMANSARI NO. 55/56 RT 02 RW 05 KEL. LEBAK SILIWANGI KEC. COBLONG', '1995-12-25', NULL, NULL, NULL, 0, 0, '4', '3273026512950003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (157, '000157', NULL, 'SOFYAN EXWANTORO', NULL, 'KP CIBEBER RT 1 RW 2 SIMPANGAN CIKARANG UTARA BEKASI JAWA BARAT', '1956-04-17', NULL, NULL, NULL, 0, 0, '4', '3216091704560004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (158, '000158', NULL, 'AQILA AYRA MYESHA MARDIAWAN', NULL, 'JL CIBANGKONG 99/120 RT 5 RW 8 CIBANGKONG BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '2008-10-16', NULL, NULL, NULL, 0, 0, '4', '3273125610090001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (159, '000159', NULL, 'KAYLA LATIFAH OKYSANPUTRI', NULL, 'JL. CIHARALANG NO.31 B RT 2 RW 2 MEKARSALUYU CIMENYAN BANDUNG JAWA BARAT', '2007-01-26', NULL, NULL, NULL, 0, 0, '4', '3204066601070002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (160, '000160', NULL, 'CLAUDIA AUDREY KURNIAWAN', NULL, 'JL.SUNIARAJA NO.118 RT 5 RW 2 KEBON JERUK ANDIR KOTA BANDUNG JAWA BARAT', '2002-04-03', NULL, NULL, NULL, 0, 0, '4', '3273054403020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (161, '000161', NULL, 'SUNENGSIH', NULL, 'JL.TAMAN SARI NO.55/56 RT 2 RW 5 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '1967-08-05', NULL, NULL, NULL, 0, 0, '4', '3273024805670013', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (162, '000162', NULL, 'ARMAN ARKAN PUTRA MARDIAWAN', NULL, 'JL CIBANGKONG 99/120 RT 5 RW 8 CIBANGKONG BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '2017-10-14', NULL, NULL, NULL, 0, 0, '4', '3273121410170005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (163, '000163', NULL, 'NIA FITRIANI', NULL, 'KOMP. PERUM UNISBA NO.167 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1974-10-16', NULL, NULL, NULL, 0, 0, '4', '3204065610740001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (164, '000164', NULL, 'HELLIANA', NULL, 'JL  KEBON KOPI GG PARAJI NO 83 RT 2 RW 5 CIBEUREUM CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1969-02-18', NULL, NULL, NULL, 0, 0, '4', '3277015802690015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (165, '000165', NULL, 'ZUNAIRA NUR KAMILA', NULL, 'KP. BOJONG KALONG RT 2 RW 2 SUMBERSARI CIPARAY BANDUNG JAWA BARAT', '2022-08-02', NULL, NULL, NULL, 0, 0, '4', '3273465105870003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (166, '000166', NULL, 'AURORA ANDALUSIA EL FATHONI', NULL, 'GG.IKHLAS NO.190/77 RT 1 RW 11 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '2022-10-03', NULL, NULL, NULL, 0, 0, '4', '6311600110322000', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (167, '000167', NULL, 'KENNY MAUDDI RACHMAYANTI', NULL, 'JL.TAMANSARI ATAS NO.27/59 GG.KARYA LAKSANA RT 3 RW 14 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1995-06-08', NULL, NULL, NULL, 0, 0, '4', '3273094608950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (168, '000168', NULL, 'NAFILAH KHAULAH ELMEDINA', NULL, 'JL. MARGAMULYA NO.35 RT 1 RW 19 CITEUREUP CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '2021-06-10', NULL, NULL, NULL, 0, 0, '4', '3277034610210003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (169, '000169', NULL, 'RIFA FAUZIAH', NULL, 'KOPO PERMAI I BLOK J NO. 21 RT 4 RW 1 SUKAMENAK MARGAHAYU BANDUNG JAWA BARAT', '1994-12-22', NULL, NULL, NULL, 0, 0, '4', '3204096212940004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (170, '000170', NULL, 'ROBI RIPANA', NULL, 'GG.NANGKASUNI NO.84/24-A RT 6 RW 18 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1995-04-10', NULL, NULL, NULL, 0, 0, '4', '3273090410950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (171, '000171', NULL, 'AGUNG RAHMAT P', NULL, 'SETIABUDHI BANDUNG', '1997-01-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (172, '000172', NULL, 'FISTI ELIANA BAREZKI', NULL, 'GRIYA BUKIT MAS II BLOK D1 NO.10 RT 5 RW 20 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '1994-12-12', NULL, NULL, NULL, 0, 0, '4', '3204125212940009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (173, '000173', NULL, 'CHAIRIAWATY', NULL, 'JL.VILLA ASRI BLOK.B NO.5/9 RT 1 RW 10 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1965-09-15', NULL, NULL, NULL, 0, 0, '4', '3273145509650006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (174, '000174', NULL, 'YANTI YULLIANTI', NULL, 'JL.WASTUKENCANA GG.NANGKASUNI NO.16/24A RT 2 RW 18 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1983-02-01', NULL, NULL, NULL, 0, 0, '4', '3273094201830002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (175, '000175', NULL, 'CHICHA NURHARISA RAMANDHA', NULL, 'JL.BABAKAN DESE RT 4 RW 6 KEBON WARU BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1998-12-28', NULL, NULL, NULL, 0, 0, '4', '3273186812980002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (176, '000176', NULL, 'WULAN ANDRIANI PUTRI', NULL, 'KP. CIGADO RT 6 RW 9 BALEENDAH BALEENDAH BANDUNG JAWA BARAT', '1984-10-24', NULL, NULL, NULL, 0, 0, '4', '3204326410840003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (177, '000177', NULL, 'AHMAD ROFI\'IL AWWAD', NULL, NULL, '2003-11-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (178, '000178', NULL, 'KHUMAIRAH', NULL, 'JL.SADANG LUHUR BLOK XIII NO.54 RT 1 RW 15 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1994-04-10', NULL, NULL, NULL, 0, 0, '4', '3273024410940015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (179, '000179', NULL, 'DESSY NOVIANTI', NULL, 'JL.PELESIRAN NO.25 / 58 RT 1 RW 5 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1982-11-15', NULL, NULL, NULL, 0, 0, '4', '3273095511820001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (180, '000180', NULL, 'EKI FITRIYANI', NULL, 'JL.MEKAR SARI NO.5 RT 6 RW 17 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1996-02-23', NULL, NULL, NULL, 0, 0, '4', '3273166302960005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (181, '000181', NULL, 'YURIKA NUR PRASETYA', NULL, NULL, '2001-04-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (182, '000182', NULL, 'EGA SANJAYA', NULL, NULL, '2002-02-14', NULL, NULL, NULL, 0, 0, '4', '3206781402020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (183, '000183', NULL, 'ALFAREZEL KHAIRIY RAHMAT', NULL, 'JL.CIBEUNYING LANDEUH RT 7 RW 4 SUKALUYU CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '2020-12-02', NULL, NULL, NULL, 0, 0, '4', '3273181402200004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (184, '000184', NULL, 'ANNISA MAYAKANIA', NULL, 'GG.TERASANA NO.136/29B RT 5 RW 3 PASIRKALIKI CICENDO KOTA BANDUNG JAWA BARAT', '1981-09-03', NULL, NULL, NULL, 0, 0, '4', '3273064903810003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (185, '000185', NULL, 'MUHDIYAH JAZA\'AN LISHABIRIN', NULL, 'JL. UNISBA RAYA NO.138 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2008-10-01', NULL, NULL, NULL, 0, 0, '4', '3204061001080004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (186, '000186', NULL, 'RODLIYAH KHUZA\'I', NULL, 'JL. UNISBA RAYA NO.138 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1954-10-24', NULL, NULL, NULL, 0, 0, '4', '3204066410540002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (187, '000187', NULL, 'JIHAN NURAINI RAMADHANI', NULL, 'JL.TAMAN SARI NO.55/56 RT 2 RW 5 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '2002-06-11', NULL, NULL, NULL, 0, 0, '4', '3273024611020006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (188, '000188', NULL, 'EDI SETIADI', NULL, 'KOMP. BOJONG KONENG MAKMUR BARAT NO.21 RT 4 RW 11 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1959-10-11', NULL, NULL, NULL, 0, 0, '4', '3204071011590001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (189, '000189', NULL, 'GHAIDA SALSABILA', NULL, 'KP.NARINGGUL RT 1 RW 5 HEGARSARI KADUNGORA GARUT JAWA BARAT', '2001-09-26', NULL, NULL, NULL, 0, 0, '4', '3205106609010004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (190, '000190', NULL, 'TUTIH BAROKAH', NULL, NULL, '1998-09-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (191, '000191', NULL, 'SUPRIATNA', NULL, 'KP.CILUMBER RT 2 RW 7 CIBOGO LEMBANG BANDUNG BARAT JAWA BARAT', '1969-09-11', NULL, NULL, NULL, 0, 0, '4', '3273120911690012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (192, '000192', NULL, 'ALDRIN FARHA KHUSNO PRATAMA', NULL, 'JL. CIMUNCANG RT 1 RW 6 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2014-12-09', NULL, NULL, NULL, 0, 0, '4', '3273141209140001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (193, '000193', NULL, 'KAYISA AWALIYA ISTIQOMAH', NULL, 'JL.CIMUNCANG  NO.13 RT 1 RW 6 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2011-10-14', NULL, NULL, NULL, 0, 0, '4', '3273145410110002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (194, '000194', NULL, 'SEPTI RAMYANTI', NULL, 'JL.CIMUNCANG  NO.13 RT 1 RW 6 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1985-09-21', NULL, NULL, NULL, 0, 0, '4', '3273146109850003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (195, '000195', NULL, 'NURIEN NABILA FAZA', NULL, 'KOMP. PESONA CISARANTEN INDAH NO.55 RT 10 RW 5 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '2012-11-09', NULL, NULL, NULL, 0, 0, '4', '3205075109120002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (196, '000196', NULL, 'SITI SUNENDIARI', NULL, 'JL.PASIRLAYUNG II NO.2-C RT 2 RW 3 PASIRLAYUNG CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1961-10-22', NULL, NULL, NULL, 0, 0, '4', '3273145303670006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (197, '000197', NULL, 'RINI CHAERANI', NULL, 'KOMP.TMN.PERSADA ASRI BLOK A-1 RT 2 RW 12 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1967-07-22', NULL, NULL, NULL, 0, 0, '4', '3273226207670002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (198, '000198', NULL, 'DADANG MULYADI', NULL, 'JL.LINGGAWASTU DLM NO.295/25 RT 7 RW 16 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1980-04-30', NULL, NULL, NULL, 0, 0, '4', '3273093004800005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (199, '000199', NULL, 'ATIE RACHMIATIE', NULL, 'JL.BATU INDAH RAYA NO.48-A RT 5 RW 3 BATUNUNGGAL BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1959-05-30', NULL, NULL, NULL, 0, 0, '4', '3273217003590002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (200, '000200', NULL, 'ASEP DUDI SUHARDINI', NULL, 'KP. JADARIA RT 3 RW 5 CIBIRU WETAN CILEUNYI BANDUNG JAWA BARAT', '1970-03-04', NULL, NULL, NULL, 0, 0, '4', '3204050304700004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (201, '000201', NULL, 'KYA SYAHIDAH TAZKYA KHAERANI', NULL, 'JL.SURYALAYA SARI NO.12 RT 1 RW 2 CIJAGRA LENGKONG KOTA BANDUNG JAWA BARAT', '1992-11-20', NULL, NULL, NULL, 0, 0, '4', '3204096011920001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (202, '000202', NULL, 'DYAH ANUGRAH UTANTI', NULL, 'KP. SINDANG PALAY RT 1 RW 8 CIGUGURGIRANG PARONGPONG BANDUNG BARAT JAWA BARAT', '1982-05-07', NULL, NULL, NULL, 0, 0, '4', '3674074507820003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (203, '000203', NULL, 'PONIDI', NULL, 'KP. PASANTREN RT 2 RW 6 SUKAMUKTI KATAPANG BANDUNG JAWA BARAT', '1967-02-02', NULL, NULL, NULL, 0, 0, '4', '3204110202670003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (204, '000204', NULL, 'ABDUL ROHMAN', NULL, 'JL. KARANG TINGGAL DALAM RT 1 RW 11 CIPEDES SUKAJADI KOTA BANDUNG JAWA BARAT', '1988-10-15', NULL, NULL, NULL, 0, 0, '4', '3213071510880004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (205, '000205', NULL, 'ELFIDA MORALISTA', NULL, 'JL.BARUNAGRI NO.78 RT 1 RW 11 SUKAJAYA LEMBANG BANDUNG BARAT JAWA BARAT', '1971-02-15', NULL, NULL, NULL, 0, 0, '4', '3217015502710002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (206, '000206', NULL, 'ZAENAL', NULL, 'JL.BARUNAGRI NO.78 RT 1 RW 11 SUKAJAYA LEMBANG BANDUNG BARAT JAWA BARAT', '1966-11-12', NULL, NULL, NULL, 0, 0, '4', '3217011112660001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (207, '000207', NULL, 'RIA RAMDHIANI S', NULL, 'JL. CIHAMPELAS CIMAUNG 115/25 RT 03 RW 07', '1998-03-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (208, '000208', NULL, 'SALMA HAYFA VICTORIA', NULL, 'PERUM BRIBLOK B9 NO. 1 KOTA TASIKMALAYA', '2000-10-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (209, '000209', NULL, 'DEVI NURMALA', NULL, 'SUBANG JAWA BARAT', '2000-08-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (210, '000210', NULL, 'SOFIE AYUNIA R', NULL, 'SEKEMIRUNG RT 04 RW 10 NO. D47', '1999-06-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (211, '000211', NULL, 'DINDA DWARAWATI', NULL, 'MENGGER HILIR RT 9 RW 4 SUKAPURA DAYEUHKOLOT BANDUNG JAWA BARAT', '1984-10-17', NULL, NULL, NULL, 0, 0, '4', '3204125710840001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (212, '000212', NULL, 'RASYID RAHMAN U', NULL, 'KOMP. KCVRI NO. 68 RT.08/06 CIPAGERAN CIMAHI UTARA', '2017-05-30', NULL, NULL, NULL, 0, 0, '4', '320307715960012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (213, '000213', NULL, 'FIRMANSYAH', NULL, 'JL.TARUNA NO.104 RT 6 RW 2 PASIR ENDAH UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '1987-02-27', NULL, NULL, NULL, 0, 0, '4', '3271062702870004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (214, '000214', NULL, 'N SAUSAN MUHAMMAD SHOLEH', NULL, 'JL.TUBAGUS ISMAIL VIII NO.50 KAV 3 RT 2 RW 10 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1984-03-15', NULL, NULL, NULL, 0, 0, '4', '3273025503840015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (215, '000215', NULL, 'N. CUCU HERAWATI', NULL, 'KP. CINTA ASIH 2/2,BANDUNG,BANJARAN,CIAPUS', '1958-08-23', NULL, NULL, NULL, 0, 0, '4', '3204136308580007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (216, '000216', NULL, 'DR. H. TATA FATHURROHMAN SH. MH', NULL, 'KP. CINTA ASIH 2/2,BANDUNG,BANJARAN,CIAPUS', '1952-03-24', NULL, NULL, NULL, 0, 0, '4', '3204132403520002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (217, '000217', NULL, 'ARIYATI FITRI', NULL, 'JL.CIWASTRA NO.291 RT 3 RW 16 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1979-10-03', NULL, NULL, NULL, 0, 0, '4', '3273225003790018', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (218, '000218', NULL, 'SITI SOLIHAT', NULL, 'KP.SUKAMANDI RT 1 RW 5 LEMBANG LEMBANG BANDUNG BARAT JAWA BARAT', '1985-01-29', NULL, NULL, NULL, 0, 0, '4', '3217016901850004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (219, '000219', NULL, 'ARIYODHANI M. LUTFULLAH', NULL, 'JL CISARANTEN KULON 5 NO.6A RT 7 RW 5 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '2003-12-29', NULL, NULL, NULL, 0, 0, '4', '3273212912030002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (220, '000220', NULL, 'ZAENAL ARIFIN', NULL, 'JATIENDAH CILENGKRANG BANDUNG JAWA BARAT', '1985-05-12', NULL, NULL, NULL, 0, 0, '4', '3204070512850003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (221, '000221', NULL, 'OKY NUGRAHA', NULL, 'KOMP. BAHAGIA PERMAI 5 NO. 49 MARGACINTA KOTA RT 5 RW 5 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1992-11-10', NULL, NULL, NULL, 0, 0, '4', '3211171110920002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (222, '000222', NULL, 'OKYSAN BARDAM', NULL, 'JL. CIHARALANG NO.31 B RT 2 RW 2 MEKARSALUYU CIMENYAN BANDUNG JAWA BARAT', '1969-10-24', NULL, NULL, NULL, 0, 0, '4', '3204062410690004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (223, '000223', NULL, 'MANIK PUPUNDEN', NULL, 'MEKARJATI NO.172 RT 5 RW 5 PASIR BIRU CIBIRU KOTA BANDUNG JAWA BARAT', '1989-05-03', NULL, NULL, NULL, 0, 0, '4', '3273254503890004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (224, '000224', NULL, 'YAYAT KARYANA', NULL, 'HIDAYAH 8 NO 139 BLOK 21 RT 3 RW 16 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1958-01-14', NULL, NULL, NULL, 0, 0, '4', '3277011401580006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (225, '000225', NULL, 'NABILAH KHAIRUNNISA', NULL, 'JL. UNISBA XIII NO.205 MANDALA MEKAR RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2005-07-25', NULL, NULL, NULL, 0, 0, '4', '3204066507050002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (226, '000226', NULL, 'NAURAH KHALILAH', NULL, 'JL. UNISBA XIII NO.205 MANDALA MEKAR RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2005-07-25', NULL, NULL, NULL, 0, 0, '4', '3204066507050003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (227, '000227', NULL, 'NAILAH KHAIRIYAH', NULL, 'JL. UNISBA XIII NO.205 MANDALA MEKAR RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2005-07-25', NULL, NULL, NULL, 0, 0, '4', '3204066507050004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (228, '000228', NULL, 'SITI MAEMUNAH', NULL, 'DUNGUSCARIANG NO.33 A/77 RT 4 RW 5 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1965-05-05', NULL, NULL, NULL, 0, 0, '4', '3273054505650006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (229, '000229', NULL, 'WULAN SUCI LESTARI', NULL, 'CISITU INDAH VII NO58 RT 3 RW 4 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1992-12-09', NULL, NULL, NULL, 0, 0, '4', '3273025209920001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (230, '000230', NULL, 'NURUL AFRIANTI', NULL, 'JL.PASIRLUYU NO.381/205A RT 2 RW 2 PASIRLUYU REGOL KOTA BANDUNG JAWA BARAT', '1982-04-28', NULL, NULL, NULL, 0, 0, '4', '3273116804820007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (231, '000231', NULL, 'SHOFIA HANIFAH NURROCHIM', NULL, 'JL.CIPEDES I NO.75 RT 7 RW 3 PAJAJARAN CICENDO KOTA BANDUNG JAWA BARAT', '2015-11-09', NULL, NULL, NULL, 0, 0, '4', '3273065109150001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (232, '000232', NULL, 'GHAZI AMANULLAH', NULL, 'JL. UNISBA XIII NO.274 RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2005-07-13', NULL, NULL, NULL, 0, 0, '4', '3204061307050001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (233, '000233', NULL, 'AINUN', NULL, 'GG.CIROYOM IV NO.250/78 RT 2 RW 8 CIROYOM ANDIR KOTA BANDUNG JAWA BARAT', '1977-11-17', NULL, NULL, NULL, 0, 0, '4', '3273056711770009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (234, '000234', NULL, 'GERY FEBRI', NULL, 'DUSUN LIMUS RT 5 RW 6 SUKAJADI SADANANYA CIAMIS JAWA BARAT', '1990-02-17', NULL, NULL, NULL, 0, 0, '4', '3207031702900001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (235, '000235', NULL, 'H. MAMUR SULAEMAN', NULL, 'KP. HAURWANGI RT 4 RW 2 HAURWANGI HAURWANGI CIANJUR JAWA BARAT', '1940-09-03', NULL, NULL, NULL, 0, 0, '4', '3203310903400001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (236, '000236', NULL, 'WILDAN YAHYA', NULL, 'KOMP. PERUM UNISBA NO. 112 JATIHANDAP CICAHEUM BDG.', '1960-11-24', NULL, NULL, NULL, 0, 0, '4', '3204062411600005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (237, '000237', NULL, 'SYIFA LAELATUSSA\'ADAH', NULL, 'GG. PAGARSIH BARAT IV RT 05 RW 07', '1999-01-17', NULL, NULL, NULL, 0, 0, '4', '3273035701990003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (238, '000238', NULL, 'DONI INDRAWAN', NULL, 'JL.INHOFTANK GG.BLOK DESA XII RT 4 RW 4 KEBON LEGA BOJONGLOA KIDUL KOTA BANDUNG JAWA BARAT', '1982-08-15', NULL, NULL, NULL, 0, 0, '4', '3273171508820005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (239, '000239', NULL, 'NANI SUTARNI', NULL, 'GG. TERASANA NO. 136/29B RT 5 RW 3', '1952-11-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (240, '000240', NULL, 'SHOLEH MUHAZIR', NULL, 'KP. PASIR MANYAR RT 1 RW 4 KARANGWANGI CIRANJANG CIANJUR JAWA BARAT', '1977-08-14', NULL, NULL, NULL, 0, 0, '4', '3203051408770001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (241, '000241', NULL, 'ELSA SELVIA', NULL, 'JL. TERUSAN CIBADUYUT 232 RT 9 RW 6', '2000-07-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (242, '000242', NULL, 'SYARAH NG', NULL, NULL, '2001-06-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (243, '000243', NULL, 'FITRIANI MILLENIA ONESHA', NULL, 'KP. TAMBAKAN RT 22 RW 05 DESA TAMBAKAN KAB. SUBANG', '2000-08-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (244, '000244', NULL, 'ALFI LUTHFIAH', NULL, NULL, '2001-07-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (245, '000245', NULL, 'AEP SAEFUDIN', NULL, 'KOMP.VIJAYAKUSUMA A.8 NO.47 RT 5 RW 10 PALASARI CIBIRU KOTA BANDUNG JAWA BARAT', '1965-11-06', NULL, NULL, NULL, 0, 0, '4', '3273251106650001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (246, '000246', NULL, 'SOLIHIN', NULL, 'PURI CIPAGERAN INDAH I BLOK F-107 RT 5 RW 27 CIPAGERAN CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1959-12-09', NULL, NULL, NULL, 0, 0, '4', '3277031209590011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (247, '000247', NULL, 'ASEP CAHYA MULYANA', NULL, 'BBK.KAREES RT 5 RW 4 MENGGER BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1999-10-05', NULL, NULL, NULL, 0, 0, '4', '3273211010990001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (248, '000248', NULL, 'ANDRI LUVITA', NULL, 'JL. CCM 2 NO. 64 RT 2 RW 16 MEKARRAHAYU MARGAASIH BANDUNG JAWA BARAT', '1989-06-07', NULL, NULL, NULL, 0, 0, '4', '3204170607890004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (249, '000249', NULL, 'DR.NANDANG SAMBAS,SH.,MH.', NULL, 'KOMP.TMN.PERSADA ASRI BLOK A-1 RT 2 RW 12 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1961-06-25', NULL, NULL, NULL, 0, 0, '4', '3273222506610002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (250, '000250', NULL, 'FAJAR AWALIA YULIANTO', NULL, 'KOMP.BUMI ASRI III JL.VILLA ASRI TENGAHV-C.26 RT 2 RW 10 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1979-07-24', NULL, NULL, NULL, 0, 0, '4', '3273142407790014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (251, '000251', NULL, 'TATA SUMPENA', NULL, 'KP. SOGA RT 1 RW 2 CANGKUANG LELES GARUT JAWA BARAT', '1967-12-08', NULL, NULL, NULL, 0, 0, '4', '3205091208670001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (252, '000252', NULL, 'TATA SUKMANA', NULL, 'KP. HAURWANGI RT 4 RW 2 HAURWANGI HAURWANGI CIANJUR JAWA BARAT', '1960-10-03', NULL, NULL, NULL, 0, 0, '4', '3203061003600002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (253, '000253', NULL, 'ATIN FRIHATININGRUM', NULL, 'JL. LINGKUNGAN 3 RT 06 RW09 NO. 57A JAKARTA BARAT', '1999-03-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (254, '000254', NULL, 'SALSABILA NOVIANI', NULL, 'PERUMAHAN GRAHA KARAWANG BLOK A-1 NO. 26', '2000-11-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (255, '000255', NULL, 'YASMIN FILLEA QAIRIN', NULL, 'KP.CIJAMBU RT 3 RW 2 CISALADA CIGOMBONG BOGOR JAWA BARAT', '2020-07-18', NULL, NULL, NULL, 0, 0, '4', '3201385807200001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (256, '000256', NULL, 'AYU JULIDA YANTI', NULL, 'SUDIRMAN GG. MANUNGGAL IIC 4/10', '1997-07-30', NULL, NULL, NULL, 0, 0, '4', '3273157007970003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (257, '000257', NULL, 'DINDA SHAFA NABILA', NULL, 'JL.H.MOCH.MESRI NO.38H RT 5 RW 6 PASIRKALIKI CICENDO KOTA BANDUNG JAWA BARAT', '2004-06-27', NULL, NULL, NULL, 0, 0, '4', '3273066706040003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (258, '000258', NULL, 'ADRIAN FARISH AKBAR', NULL, 'KP.SUKASARI NO.1 RT 1 RW 12 PAGERWANGI LEMBANG BANDUNG BARAT JAWA BARAT', '2018-07-15', NULL, NULL, NULL, 0, 0, '4', '3217011507180004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (259, '000259', NULL, 'RATNA WIDIAN NINGKE', NULL, 'JL. ROROJONGGRANG IV KOMP. MELONG KOTA TEGAL ', '1999-12-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (260, '000260', NULL, 'AGUNG PRASETIO', NULL, 'JL. PASIRLUHUR RT 3 RW 12 PADASUKA CIMENYAN BANDUNG JAWA BARAT', '1998-10-04', NULL, NULL, NULL, 0, 0, '4', '3204061004980004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (261, '000261', NULL, 'SUCI TRI LESTARI', NULL, 'KP. SUKARAME DESA LANGENSARI RT 01 RW 02', '1999-12-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (262, '000262', NULL, 'ERMINA WIDIYASTUTI', NULL, 'JL.PROF.EYCKMAN NO.36 RT 1 RW 8 PASTEUR SUKAJADI KOTA BANDUNG JAWA BARAT', '1979-09-25', NULL, NULL, NULL, 0, 0, '4', '3273076509790008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (263, '000263', NULL, 'NURSIDAH', NULL, 'JL.MADHAPI NO.180/41 RT 4 RW 8 SUKAMAJU CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1966-03-18', NULL, NULL, NULL, 0, 0, '4', '3273145803660002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (264, '000264', NULL, 'IR. ASEP HARIYANTO, M.SI', NULL, 'JL. UNISBA XIII NO.205 MANDALA MEKAR RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1971-09-13', NULL, NULL, NULL, 0, 0, '4', '3204061309710005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (265, '000265', NULL, 'IMADUDDIN ZANKY AL-GHAZI', NULL, 'JL.TUBAGUS ISMAIL VIII NO.50 KAV 3 RT 2 RW 10 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2010-03-28', NULL, NULL, NULL, 0, 0, '4', '3273022803100001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (266, '000266', NULL, 'MELINDHA VIOLA', NULL, 'JL. BANTEN LAMA KM 05 KP. SUKABELA KAB. SERANG', '1996-06-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (267, '000267', NULL, 'MUHAMMAD IQBAL AN SHARY', NULL, 'JL.CIMUNCANG  NO.13 RT 1 RW 6 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1985-06-15', NULL, NULL, NULL, 0, 0, '4', '3273051506850003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (268, '000268', NULL, 'GINA OKTAVIANI', NULL, 'JL. SALAMODIN NO. 50 RT 6 RW 2', '1998-12-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (269, '000269', NULL, 'RAKA BAGUS PRADITA', NULL, NULL, '2009-08-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (270, '000270', NULL, 'MUNIRA DIAHSTY', NULL, 'AIR KUNING RT 01 RW 13 KOTA AMBON', '2002-02-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (271, '000271', NULL, 'MUHAMAD YOGA EKA SAPUTRA', NULL, 'JURONG LHOK BATEE RT 0 RW 0 COT ABEUK SUKAJAYA KOTA SABANG ACEH', '2001-03-23', NULL, NULL, NULL, 0, 0, '4', '1406012303010006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (272, '000272', NULL, 'SITI KOMALASARI', NULL, 'JL. UNISBA I NO. 20 KOMP. UNISBA MANDALAMEKAR SAKINAH RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1970-04-18', NULL, NULL, NULL, 0, 0, '4', '3204065804700005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (273, '000273', NULL, 'MIZAN AL-QISTI NOOR RAMADHAN', NULL, 'JL. UNISBA I NO. 20 KOMP. UNISBA MANDALAMEKAR SAKINAH RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1970-04-18', NULL, NULL, NULL, 0, 0, '4', '3204060211020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (274, '000274', NULL, 'ARDIAVITA QUR\'ANIL NAHDA', NULL, 'KP SIMPANG RT 3 RW 16 PANUNDAAN CIWIDEY BANDUNG JAWA BARAT', '2017-09-02', NULL, NULL, NULL, 0, 0, '4', '3204394902170001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (275, '000275', NULL, 'RIANTI ARIA PRATIWI', NULL, 'PASIRKALIKI BARAT NO.8 RT 2 RW 15 SADANG SERANG COBLONG KOTA BANDUNG JAWA BARAT', '1993-04-30', NULL, NULL, NULL, 0, 0, '4', '3211117004930007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (276, '000276', NULL, 'DAMRIZAL', NULL, 'SEKELIMUS VIII NO.15 RT 2 RW 6 BATUNUNGGAL BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1970-09-21', NULL, NULL, NULL, 0, 0, '4', '3273212109700001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (277, '000277', NULL, 'IRFAN GUNAWAN', NULL, 'JL AL-FATIH III NO.8 RT 5 RW 5 CIHANJUANG PARONGPONG BANDUNG BARAT JAWA BARAT', '1986-06-22', NULL, NULL, NULL, 0, 0, '4', '3211182206860002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (278, '000278', NULL, 'TIA YULIAWATI', NULL, 'JL AL-FATIH III NO.8 RT 5 RW 5 CIHANJUANG PARONGPONG BANDUNG BARAT JAWA BARAT', '1990-06-13', NULL, NULL, NULL, 0, 0, '4', '3211185306900006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (279, '000279', NULL, 'POPON', NULL, 'KOMP.VIJAYAKUSUMA A.8 NO.47 RT 5 RW 10 PALASARI CIBIRU KOTA BANDUNG JAWA BARAT', '1968-06-06', NULL, NULL, NULL, 0, 0, '4', '3273254607680003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (280, '000280', NULL, 'DIANA ROSMAYANTI ADNAN', NULL, 'JL.SARIKASO III NO.22 RT 3 RW 1 SARIJADI SUKASARI KOTA BANDUNG JAWA BARAT', '1981-05-08', NULL, NULL, NULL, 0, 0, '4', '3273014508810003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (281, '000281', NULL, 'ABDUL HARIS MAULANA', NULL, 'Dusun Sabrang RT 13 RW 3 CILANDAK LOR ANJATAN INDRAMAYU JAWA BARAT', '2000-06-18', NULL, NULL, NULL, 0, 0, '4', '3212231806000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (282, '000282', NULL, 'KAYLA NADHIFA ALMAIRA', NULL, 'KP. LEBAK SIUH RT 5 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '2019-04-01', NULL, NULL, NULL, 0, 0, '4', '3204064401190003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (283, '000283', NULL, 'FANI EKA MARTIZA', NULL, 'PERUM JASMINE PARK B9 KARAWANG', '2000-10-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (284, '000284', NULL, 'HANDARI PRIYATI', NULL, 'JL. PAHLAWAN GG. ALAMANDA 1 BOJONG KACOR NO. 146 RT 3 RW 13 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '1987-04-18', NULL, NULL, NULL, 0, 0, '4', '3204065804870002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (285, '000285', NULL, 'LIYA SUKMA MULIYA', NULL, 'JL.JATAYU II NO.28/72 RT 1 RW 8 HUSEIN SASTRANEGARA CICENDO KOTA BANDUNG JAWA BARAT', '1959-11-01', NULL, NULL, NULL, 0, 0, '4', '3273065101590001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (286, '000286', NULL, 'IHIN', NULL, 'KP. BABAKAN RT 1 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1969-01-06', NULL, NULL, NULL, 0, 0, '4', '3204060106690006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (287, '000287', NULL, 'CUCU AISAH', NULL, 'KP. BABAKAN RT 1 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1969-01-06', NULL, NULL, NULL, 0, 0, '4', '3204065008740005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (288, '000288', NULL, 'LELY SYIDDATUL AKLIYAH,ST,M.SI', NULL, 'JL.SOEKARNO HATTA NO.566 RT 1 RW 12 SEKEJATI BUAHBATU KOTA BANDUNG JAWA BARAT', '1980-07-29', NULL, NULL, NULL, 0, 0, '4', '3273226907800001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (289, '000289', NULL, 'WAWAN HERMAWAN', NULL, 'JL. INHOFTHANK GG.PERIKANAN II NO.220 RT 4 RW 5 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '1977-10-01', NULL, NULL, NULL, 0, 0, '4', '3207071001770004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (290, '000290', NULL, 'THAUFIQURROCHMAN AKMAL ZAENAL', NULL, 'PERUM UNISBA JL. UNISBA IV NO. 82 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2010-02-01', NULL, NULL, NULL, 0, 0, '4', '3204060201100001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (291, '000291', NULL, 'INTANIA MUSTIKA DEWI', NULL, 'JL.CIHAMPELAS NO.59-A/35-B RT 1 RW 5 CIPAGANTI COBLONG KOTA BANDUNG JAWA BARAT', '1989-02-27', NULL, NULL, NULL, 0, 0, '4', '3273026702890001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (292, '000292', NULL, 'NINA FITRIANA', NULL, 'JL.NANGKASUNI NO.100/24-A RT 5 RW 18 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1979-08-29', NULL, NULL, NULL, 0, 0, '4', '3273096908790002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (293, '000293', NULL, 'DIAR HERAWATI', NULL, 'JL.MENTOR KOMP.LAPAN NO.55 RT 3 RW 7 SUKARAJA CICENDO KOTA BANDUNG JAWA BARAT', '1981-09-14', NULL, NULL, NULL, 0, 0, '4', '3273065409810001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (294, '000294', NULL, 'ENTO SUCIPTO', NULL, 'KOMP. CIBIRU INDAH VIII JL. JATI NO. 39 RT 5 RW 12 CIBIRU WETAN CILEUNYI BANDUNG JAWA BARAT', '1968-07-17', NULL, NULL, NULL, 0, 0, '4', '3204051707680004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (295, '000295', NULL, 'SYAHARA HANIQ AINI', NULL, 'KP. PASANTREN RT 3 RW 17 CIMEKAR CILEUNYI BANDUNG JAWA BARAT', '2001-02-22', NULL, NULL, NULL, 0, 0, '4', '3204056202010007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (296, '000296', NULL, 'KEMAL PRI HUTAMA', NULL, 'TAMAN MUTIARA 2B NO. 8 RT 5 RW 16 KARANGMEKAR CIMAHI TENGAH KOTA CIMAHI JAWA BARAT', '1989-02-06', NULL, NULL, NULL, 0, 0, '4', '3273240206890001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (297, '000297', NULL, 'PUTTY WULANDARI APRIANI', NULL, 'TAMAN MUTIARA 2B NO. 8 RT 5 RW 16 KARANGMEKAR CIMAHI TENGAH KOTA CIMAHI JAWA BARAT', '1991-07-04', NULL, NULL, NULL, 0, 0, '4', '3277024704910014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (298, '000298', NULL, 'DR. ALHAMUDDIN', NULL, 'KP. PASIR PANJANG RT 3 RW 6 JAGABAYA CIMAUNG BANDUNG JAWA BARAT', '1982-05-01', NULL, NULL, NULL, 0, 0, '4', '1671020501820011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (299, '000299', NULL, 'RAJAB CIPTA LESTARI', NULL, 'SOS KINDERDORF RT 1 RW 7 LEMBANG LEMBANG BANDUNG BARAT JAWA BARAT', '1993-11-01', NULL, NULL, NULL, 0, 0, '4', '3217015101930001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (300, '000300', NULL, 'REVINA APRILIA PUTRI', NULL, 'GG.CIROYOM IV NO.250/78 RT 2 RW 8 CIROYOM ANDIR KOTA BANDUNG JAWA BARAT', '2011-10-04', NULL, NULL, NULL, 0, 0, '4', '3273055004110001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (301, '000301', NULL, 'RIO DANANJAYA', NULL, 'KOMP.DE MARRAKESH BLOK A-4 NO.43 RT 5 RW 7 DERWATI RANCASARI KOTA BANDUNG JAWA BARAT', '1982-01-03', NULL, NULL, NULL, 0, 0, '4', '3273270103820003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (302, '000302', NULL, 'RUMAISHA FADHILAH RAHMAH', NULL, 'KOMP.DE MARRAKESH BLOK A-4 NO.43 RT 5 RW 7 DERWATI RANCASARI KOTA BANDUNG JAWA BARAT', '2013-07-30', NULL, NULL, NULL, 0, 0, '4', '3273237007130002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (303, '000303', NULL, 'OKY NUGRAHA', NULL, 'KOMP. BAHAGIA PERMAI 5 NO. 49 MARGACINTA KOTA RT 5 RW 5 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1992-11-10', NULL, NULL, NULL, 0, 0, '4', '3211171110920002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (304, '000304', NULL, 'WIYARTI NUR ACHMAD', NULL, 'CILENGKRANG 2 RT 4 RW 8 PALASARI CIBIRU KOTA BANDUNG JAWA BARAT', '1989-03-06', NULL, NULL, NULL, 0, 0, '4', '3273254306890002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (305, '000305', NULL, 'AIDA ISTIHAMAH EFFENDI', NULL, 'JL.MENTOR KOMP.LAPAN NO.55 RT 3 RW 7 SUKARAJA CICENDO KOTA BANDUNG JAWA BARAT', '1999-12-06', NULL, NULL, NULL, 0, 0, '4', '3273065206990002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (306, '000306', NULL, 'AZKIA RAUDHA SHAFURA', NULL, NULL, '1998-08-31', NULL, NULL, NULL, 0, 0, '4', '3672017108580002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (307, '000307', NULL, 'FATIMAH MALAHAYATI', NULL, 'JL. SADANG LUHUR V NO.2 RT 3 RW 15 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2017-12-02', NULL, NULL, NULL, 0, 0, '4', '3273025202170004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (308, '000308', NULL, 'FARIEL ARDHANI', NULL, 'JL DAGO POJOK NO.24/161-C RT 6 RW 5 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2015-07-22', NULL, NULL, NULL, 0, 0, '4', '3273022207150002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (309, '000309', NULL, 'AHMAD ARIF NURRAHMAN', NULL, 'PERUMAHAN TAMAN MADINA JL.PERMATA INTEN RT 7 RW 11 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '1985-08-08', NULL, NULL, NULL, 0, 0, '4', '3306060808850001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (310, '000310', NULL, 'MARSHA SALSABILA', NULL, 'BALI MATRAMAN RT 13 RW 9 MANGGARAI TEBET KOTA ADM. JAKARTA SELATAN DKI JAKARTA', '2000-09-21', NULL, NULL, NULL, 0, 0, '4', '3174016109000002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (311, '000311', NULL, 'SITI WULANSARI', NULL, 'JL.PACUAN KUDA NO.16 RT 2 RW 6 SUKAMISKIN ARCAMANIK KOTA BANDUNG JAWA BARAT', '1973-04-14', NULL, NULL, NULL, 0, 0, '4', '3273245404730002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (312, '000312', NULL, 'M RAYYAN FARYZA', NULL, 'SITUSARI WETAN NO. 32', '2019-09-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (313, '000313', NULL, 'M HAFIZH RAMDHANI', NULL, 'PURI CIPAGERAN INDAH I BLOK F-107 RT 5 RW 27 CIPAGERAN CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1996-03-02', NULL, NULL, NULL, 0, 0, '4', '3277030302960024', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (314, '000314', NULL, 'YOLANDA DEVIRA OKTAVIA', NULL, 'KOMP. TWI FWB 24 NO. 05 RT 1 RW 6 WARNASARI CITANGKIL KOTA CILEGON BANTEN', '1994-10-26', NULL, NULL, NULL, 0, 0, '4', '3672086610940001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (315, '000315', NULL, 'ADAM IBRAHIM', NULL, 'KP. CIBEUREUM RT 1 RW 12 CIBEUREUM KERTASARI BANDUNG JAWA BARAT', '1995-04-22', NULL, NULL, NULL, 0, 0, '4', '3204310107870020', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (316, '000316', NULL, 'HENI KANIA RUSTIANA', NULL, 'DACOTA SELATAN 5 NO 396 A RT 5 RW 23 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1975-12-08', NULL, NULL, NULL, 0, 0, '4', '3277015208750039', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (317, '000317', NULL, 'RATU NAILAH ANDINA', NULL, 'JL.NANGKASUNI NO.100/24-A RT 5 RW 18 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2005-01-29', NULL, NULL, NULL, 0, 0, '4', '3273096901050001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (318, '000318', NULL, 'IMAM INDRATNO', NULL, 'JL.PACUAN KUDA NO.16 RT 2 RW 6 SUKAMISKIN ARCAMANIK KOTA BANDUNG JAWA BARAT', '1970-08-09', NULL, NULL, NULL, 0, 0, '4', '3273240809700001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (319, '000319', NULL, 'PEPEN KARYA SEBAYANG', NULL, 'JL. PURI DAGO V NO. 30 RT 06 RW 15', '1960-02-15', NULL, NULL, NULL, 0, 0, '4', '3273181502600002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (320, '000320', NULL, 'ARIEF RACHMAN HAKIM', NULL, 'DUNGUSCARIANG NO.33 A/77 RT 4 RW 5 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1989-12-16', NULL, NULL, NULL, 0, 0, '4', '3273051612890004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (321, '000321', NULL, 'WANDA ARINI ALMA NAFISYA', NULL, 'KOMP. TWI FWB 24 NO. 05 RT 1 RW 6 WARNASARI CITANGKIL KOTA CILEGON BANTEN', '2007-07-18', NULL, NULL, NULL, 0, 0, '4', '3672085807070002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (322, '000322', NULL, 'AMANDA AINI ZAKIA', NULL, 'KOMP. TWI FWB 24 NO. 05 RT 1 RW 6 WARNASARI CITANGKIL KOTA CILEGON BANTEN', '2005-08-11', NULL, NULL, NULL, 0, 0, '4', '3672084811050001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (323, '000323', NULL, 'CICIH NURYAMAH', NULL, 'KOMP. TWI FWB 24 NO. 05 RT 1 RW 6 WARNASARI CITANGKIL KOTA CILEGON BANTEN', '1972-11-05', NULL, NULL, NULL, 0, 0, '4', '3672085105720001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (324, '000324', NULL, 'RINA MARYAM S, SY', NULL, 'JL.HAUR PANCUH II NO.8 RT 4 RW 4 LEBAK GEDE COBLONG KOTA BANDUNG JAWA BARAT', '1991-02-15', NULL, NULL, NULL, 0, 0, '4', '3273025502910002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (325, '000325', NULL, 'NANAN SEKARWANA,DR', NULL, 'BATUNUNGGAL ABADI RAYA 8 RT 2 RW 5 MENGGER BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1949-04-11', NULL, NULL, NULL, 0, 0, '4', '3273210411490001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (326, '000326', NULL, 'DINNI ANGGI LESTARI', NULL, 'JL CIDAMAR GG H  ABDULLAH III RT 3 RW 8 PASIRKALIKI CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1996-09-21', NULL, NULL, NULL, 0, 0, '4', '3277036109960006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (327, '000327', NULL, 'ADAM AFFAN', NULL, 'JL.SADANG LUHUR BLOK XIII NO.54 RT 1 RW 15 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2020-10-03', NULL, NULL, NULL, 0, 0, '4', '3273021003200003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (328, '000328', NULL, 'RATU FENICHAIRUNNISA', NULL, 'JL.TARUNA VI NO.19 RT 6 RW 2 PASIR ENDAH UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '1990-04-02', NULL, NULL, NULL, 0, 0, '4', '3173054402900003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (329, '000329', NULL, 'MUHAMMAD AZKA NURIL FAZA', NULL, 'KOMP. PESONA CISARANTEN INDAH NO.55 RT 10 RW 5 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '2017-07-16', NULL, NULL, NULL, 0, 0, '4', '3273141607170001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (330, '000330', NULL, 'YULI ROHAYATI', NULL, 'JL. CIBUNUT NO. 216/34B RT 5 RW 11 KEBON PISANG SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '1976-07-07', NULL, NULL, NULL, 0, 0, '4', '3273194707760007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (331, '000331', NULL, 'AISYAH SEKARAYU', NULL, 'KOMP.UNISBA JL.UNISBA IV NO.65 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2001-03-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (332, '000332', NULL, 'MUHAMAD DZIKRON. AM', NULL, 'KOMP.UNISBA JL.UNISBA IV NO.65 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1967-05-03', NULL, NULL, NULL, 0, 0, '4', '3204060503670002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (333, '000333', NULL, 'YUSEP SEPTIANDI', NULL, 'JL. CIHANJUANG KP BABUT GIRANG GG. ATIB RT 4 RW 11 CIBABAT CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1986-09-15', NULL, NULL, NULL, 0, 0, '4', '3273021509860002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (334, '000334', NULL, 'NOVA YULIATI', NULL, 'BLOK CITOPENG RT 5 RW 22 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1968-05-11', NULL, NULL, NULL, 0, 0, '4', '3277014511680001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (335, '000335', NULL, 'MAUZA AHNAF NUFAIL', NULL, 'JL.PASIR IMPUN ATAS KOMP.CITRA WANAGARI RESIDENCE KAV 4 RT 5 RW 12 KARANG PAMULANG MANDALAJATI KOTA BANDUNG JAWA BARAT', '2016-02-08', NULL, NULL, NULL, 0, 0, '4', '3273300208160001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (336, '000336', NULL, 'DEWI RAHMI', NULL, 'JL. RAYA CIMINDI RT 4 RW 15 CIGUGUR TENGAH CIMAHI TENGAH KOTA CIMAHI JAWA BARAT', '1969-04-14', NULL, NULL, NULL, 0, 0, '4', '3277025404690016', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (337, '000337', NULL, 'GINAYYA CAHYA RAHMANI', NULL, 'JL. UNISBA RAYA NO.164 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2004-02-02', NULL, NULL, NULL, 0, 0, '4', '3204064202040001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (338, '000338', NULL, 'RAISYA AZHARA', NULL, 'JL. UNISBA RAYA NO.164 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2010-04-12', NULL, NULL, NULL, 0, 0, '4', '3204064412100001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (339, '000339', NULL, 'GIFARI BAIHAQI', NULL, 'KOMP. PERMATA BIRU BLOK W-2 NO. 109 RT 2 RW 29 CIMEKAR CILEUNYI BANDUNG JAWA BARAT', '2011-04-18', NULL, NULL, NULL, 0, 0, '4', '3205071804110002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (340, '000340', NULL, 'ERWIN WINDARSAH', NULL, 'KP. SUKARAME RT 5 RW 1 SINDANGPANON BANJARAN BANDUNG JAWA BARAT', '1971-10-04', NULL, NULL, NULL, 0, 0, '4', '3204131004710007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (341, '000341', NULL, 'MUTIARA AZKA SAHARANI', NULL, 'KP. SUKARAME RT 5 RW 1 SINDANGPANON BANJARAN BANDUNG JAWA BARAT', '2003-08-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (342, '000342', NULL, 'HANIFA SYIFA KHAIRUNISA', NULL, 'JL.SUKAMULYA RT 5 RW 10 KOPO BOJONGLOA KALER KOTA BANDUNG JAWA BARAT', '2004-07-17', NULL, NULL, NULL, 0, 0, '4', '3273046707040003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (343, '000343', NULL, 'RIFNI SEPTRIANI', NULL, 'KP. TABRIK RT 3 RW 9 BANJARAN WETAN BANJARAN BANDUNG JAWA BARAT', '1993-09-21', NULL, NULL, NULL, 0, 0, '4', '3204136109930001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (344, '000344', NULL, 'FATHURAHMAN MARSHALL AVICENA', NULL, 'KOMP. PERUM UNISBA 130 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2001-06-15', NULL, NULL, NULL, 0, 0, '4', '3204061506010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (345, '000345', NULL, 'ELMAR MAROZA', NULL, 'KOMP. PERUM UNISBA 130 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1969-08-25', NULL, NULL, NULL, 0, 0, '4', '3204062308690001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (346, '000346', NULL, 'DENI SAPTAWAN', NULL, 'KOMP.TAMAN BUNGA SUKAMUKTI II BLOK B NO,6 RT 3 RW 7 SUKAMUKTI KATAPANG BANDUNG JAWA BARAT', '1975-11-09', NULL, NULL, NULL, 0, 0, '4', '3204111109750012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (347, '000347', NULL, 'AZKIA NAILA R', NULL, 'PERUM UNISBA X NO. 167 JATIHANDAP CICAHEUM', '1999-04-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (348, '000348', NULL, 'FAHMI FATWA ROSYADI SATRIA HAMDANI', NULL, 'JL. MARGAMULYA NO.35 RT 1 RW 19 CITEUREUP CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1989-01-19', NULL, NULL, NULL, 0, 0, '4', '3277031901890015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (349, '000349', NULL, 'KEENAN GANI ALFARIZI', NULL, 'PERUM RANCAMANYAR INDAH B-55 RT 1 RW 22 RANCAMANYAR BALEENDAH BANDUNG JAWA BARAT', '2019-09-01', NULL, NULL, NULL, 0, 0, '4', '3204320901190005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (350, '000350', NULL, 'LILIS ATING MULYATI', NULL, 'JL. ANDIR 132A/78', '1962-04-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (351, '000351', NULL, 'KHONSA QAYYIMA', NULL, 'JL.TUBAGUS ISMAIL VIII NO.50 KAV 3 RT 2 RW 10 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2008-09-20', NULL, NULL, NULL, 0, 0, '4', '3273026009080002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (352, '000352', NULL, 'SHOFIA SALSABILA', NULL, 'JL.PASIRLAYUNG TIMUR II / B-28 RT 3 RW 2 PASIRLAYUNG CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2001-02-24', NULL, NULL, NULL, 0, 0, '4', '3273146402010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (353, '000353', NULL, 'ONIH SITI FATHONAH', NULL, NULL, '2000-04-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (354, '000354', NULL, 'ARSYAD SYAUQI', NULL, 'JL.KEBON BIBIT UTARA NO.15B/58 RT 4 RW 10 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2020-05-05', NULL, NULL, NULL, 0, 0, '4', '3273090505200001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (355, '000355', NULL, 'WAWAN YUSTIAWAN', NULL, 'PERUM UNISBA RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1968-04-25', NULL, NULL, NULL, 0, 0, '4', '3204062504680001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (356, '000356', NULL, 'AQILA MISHA', NULL, 'GG.PANCAMARGA NO.14 RT 3 RW 12 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2018-05-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (357, '000357', NULL, 'DANI GUMILAR', NULL, 'KP. LEBAKWANGI RT 3 RW 2 SEKARWANGI SOREANG BANDUNG JAWA BARAT', '1984-05-28', NULL, NULL, NULL, 0, 0, '4', '3279032805840002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (358, '000358', NULL, 'AJAT SUDRAJAT', NULL, 'JL DAGO POJOK NO.24/161-C RT 6 RW 5 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1980-03-17', NULL, NULL, NULL, 0, 0, '4', '3273021703800013', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (359, '000359', NULL, 'DORIS YULIANA KUSWARA', NULL, 'KP. BANTARMUNCANG RT 03 RW 06 SUKABUMI', '2001-11-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (360, '000360', NULL, 'ANNISA RACHMANI TYANINGSIH', NULL, 'JL.VILLA ASRI SELATAN NO.6/E-7 - KOMP.BUMI ASRI III RT 7 RW 10 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1984-02-03', NULL, NULL, NULL, 0, 0, '4', '3273144203840004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (361, '000361', NULL, 'DELLA TRISNAWATI', NULL, NULL, '2000-12-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (362, '000362', NULL, 'SANTI INDRA ASTUTI', NULL, 'JL. CIJAWURA INDAH IV NO. 12', '1970-08-15', NULL, NULL, NULL, 0, 0, '4', '3273225508700005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (363, '000363', NULL, 'RAGAS ALMALIKI DWIPUTRA SUPRIYO', NULL, 'KOMP.CIJAMBE INDAH JL.VIJAYA KUSUMA II NO.6 RT 3 RW 7 PASIR ENDAH UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '2009-01-10', NULL, NULL, NULL, 0, 0, '4', '3273260110090001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (364, '000364', NULL, 'ROUFA MUHAMMAD ALFATH PUTRA SUPRIYO', NULL, 'KOMP.CIJAMBE INDAH JL.VIJAYA KUSUMA II NO.6 RT 3 RW 7 PASIR ENDAH UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '2014-04-08', NULL, NULL, NULL, 0, 0, '4', '3273260408140002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (365, '000365', NULL, 'FRENCY SISKA', NULL, 'KOMP.CIJAMBE INDAH JL.VIJAYA KUSUMA II NO.6 RT 3 RW 7 PASIR ENDAH UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '1981-08-08', NULL, NULL, NULL, 0, 0, '4', '3273024808810018', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (366, '000366', NULL, 'MUHAMAD FARRAS MUBAROK', NULL, 'GG.H.SUKARI NO.11 RT 6 RW 1 SUKARAJA CICENDO KOTA BANDUNG JAWA BARAT', '2005-05-02', NULL, NULL, NULL, 0, 0, '4', '3273060502050004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (367, '000367', NULL, 'NUZUL PUTRI DELIANI', NULL, 'JL. PAGARSIH GG. SITI MARIAH V NO. 222E/86', '2000-12-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (368, '000368', NULL, 'M. SELGY RIO AUZZA M.S', NULL, 'KOMP. TWI DWA 10 NO. 03 RT 3 RW 5 WARNASARI CITANGKIL KOTA CILEGON BANTEN', '1999-08-16', NULL, NULL, NULL, 0, 0, '4', '3672081008990002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (369, '000369', NULL, 'NIA NUR AZIZAH', NULL, 'KP. BOJONG KALONG RT 2 RW 2 SUMBERSARI CIPARAY BANDUNG JAWA BARAT', '1995-12-02', NULL, NULL, NULL, 0, 0, '4', '3273125402950005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (370, '000370', NULL, 'MIKHAYLA ALMIRA SYAFIQA', NULL, 'KP.SUKASARI NO.1 RT 1 RW 12 PAGERWANGI LEMBANG BANDUNG BARAT JAWA BARAT', '2014-02-02', NULL, NULL, NULL, 0, 0, '4', '3217014202140001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (371, '000371', NULL, 'LUTHFI RAJAB NOOR MUHAMMAD', NULL, 'JL. UNISBA I NO. 20 KOMP. UNISBA MANDALAMEKAR SAKINAH RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2008-06-30', NULL, NULL, NULL, 0, 0, '4', '3204063007080004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (372, '000372', NULL, 'MUHAMMAD AZHAR ABDILLAH', NULL, 'JL.IRIGASI II CIPAGALO GIRANG RT 6 RW 7 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '2001-07-26', NULL, NULL, NULL, 0, 0, '4', '3273112607010006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (373, '000373', NULL, 'SRIYANTI', NULL, 'KOMP. GBA-2  BLOK. J-6  NO.2 RT 6 RW 8 CIPAGALO BOJONGSOANG BANDUNG JAWA BARAT', '1972-05-09', NULL, NULL, NULL, 0, 0, '4', '3204084509720007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (374, '000374', NULL, 'YOHANES DE BRITTO ENDRA ADITYAWAN', NULL, 'JL MALEBER UTARA NO.175 RT 5 RW 6 GARUDA ANDIR KOTA BANDUNG JAWA BARAT', '1979-04-29', NULL, NULL, NULL, 0, 0, '4', '3275052904790006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (375, '000375', NULL, 'ISRAR MALAKA SAID SUBANDY', NULL, 'KOMP.PASADENA JL.TANJUNG D2. NO.3 RT 4 RW 11 MARGAHAYU UTARA BABAKAN CIPARAY KOTA BANDUNG JAWA BARAT', '2003-01-30', NULL, NULL, NULL, 0, 0, '4', '3273173001030003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (376, '000376', NULL, 'DEDE LILIS CH.', NULL, 'KOMP.PASADENA JL.TANJUNG D2. NO.3 RT 4 RW 11 MARGAHAYU UTARA BABAKAN CIPARAY KOTA BANDUNG JAWA BARAT', '1971-01-10', NULL, NULL, NULL, 0, 0, '4', '3273174110710004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (377, '000377', NULL, 'DESI NATALY DALIMUNTHE', NULL, 'JL. UNISBA IV NO. 62 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1966-12-26', NULL, NULL, NULL, 0, 0, '4', '3204066612660001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (378, '000378', NULL, 'NURLELI', NULL, 'JL. GAMA NO.4 RT 3 RW 5 CIGADUNG CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1963-09-14', NULL, NULL, NULL, 0, 0, '4', '3273185409630002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (379, '000379', NULL, 'IRAWATI', NULL, 'JL.GRAHA NO.17 RT 3 RW 1 CIPADUNG KIDUL PANYILEUKAN KOTA BANDUNG JAWA BARAT', '1966-06-18', NULL, NULL, NULL, 0, 0, '4', '3273285806660001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (380, '000380', NULL, 'MARDI', NULL, 'JL.BINONG JATI RT 5 RW 3 BINONG BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1966-11-20', NULL, NULL, NULL, 0, 0, '4', '3273120109680011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (381, '000381', NULL, 'ALIFA PUTRI NURROCHIM', NULL, 'JL.CIPEDES I NO.75 RT 7 RW 3 PAJAJARAN CICENDO KOTA BANDUNG JAWA BARAT', '2006-08-20', NULL, NULL, NULL, 0, 0, '4', '3273066008060002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (382, '000382', NULL, 'RITA NURDIANTI', NULL, 'DUSUN PARAKAN RT 01 RW 02', '2001-07-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (383, '000383', NULL, 'AZZAHRA FATIMAH RAHAYU', NULL, 'JL. MEKAR NO. 54 KOMPLEK BUMI PITALOKA', '2001-07-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (384, '000384', NULL, 'HASYA AULIA FATHARRANI', NULL, 'KOMP. MANDALAMEKAR SAKINAH  JL. UNISBA NO. 97 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2009-05-26', NULL, NULL, NULL, 0, 0, '4', '3204066605090004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (385, '000385', NULL, 'MEISIFA NURFADILAH', NULL, 'JL.PAMOYANAN NO.9A/66 RT 8 RW 4 PAMOYANAN CICENDO KOTA BANDUNG JAWA BARAT', '2001-07-05', NULL, NULL, NULL, 0, 0, '4', '3273064705010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (386, '000386', NULL, 'RANI YUNINGSIH', NULL, 'JL.PAMOYANAN NO.9A/66 RT 8 RW 4 PAMOYANAN CICENDO KOTA BANDUNG JAWA BARAT', '1966-12-05', NULL, NULL, NULL, 0, 0, '4', '3273065205860004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (387, '000387', NULL, 'MUHAMMAD ARYA AL-FADHILLA', NULL, 'JL. SUKAHAJI INDAH I NO. 25 C RT 2 RW 7 SUKARASA SUKASARI KOTA BANDUNG JAWA BARAT', '2001-06-30', NULL, NULL, NULL, 0, 0, '4', '3273013006010005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (388, '000388', NULL, 'M. HUSNI SYAM. SH. LLM', NULL, 'KOMP.UNISBA  NO.284 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1958-09-07', NULL, NULL, NULL, 0, 0, '4', '3204060907580004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (389, '000389', NULL, 'EPAN NURDIN', NULL, 'KOMP. MEGABRATA NO.95 RT 1 RW 11 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1980-10-27', NULL, NULL, NULL, 0, 0, '4', '3273222710800006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (390, '000390', NULL, 'SANDRINA DEWINTA SAPUTRI PRATAMA', NULL, 'JL.DAGO BIRU RT 3 RW 4 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2002-06-27', NULL, NULL, NULL, 0, 0, '4', '3273026706020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (391, '000391', NULL, 'NANANG PERMANA', NULL, 'KP PAGERAGEUNG TENGAH RT 3 RW 6 PAGERAGEUNG PAGERAGEUNG TASIKMALAYA JAWA BARAT', '1965-08-12', NULL, NULL, NULL, 0, 0, '4', '3206380812650001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (392, '000392', NULL, 'IYAN BACHTIAR', NULL, 'JL. UNISBA RAYA 118 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1967-06-18', NULL, NULL, NULL, 0, 0, '4', '3204061806670008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (393, '000393', NULL, 'DANI ADHIA WARDANA', NULL, 'JL.LABUAN NO.33 RT 2 RW 4 KEBON WARU BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1977-07-29', NULL, NULL, NULL, 0, 0, '4', '3273122907770006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (394, '000394', NULL, 'MUHAMMAD SA\'ID MUMTAZ', NULL, 'SEKELIMUS VIII NO.15 RT 2 RW 6 BATUNUNGGAL BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '2006-09-19', NULL, NULL, NULL, 0, 0, '4', '3273211909060001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (395, '000395', NULL, 'IMAS OSEU SUNDAYANI', NULL, 'PERUM UNISBA JL. UNISBA IV NO. 82 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1970-08-08', NULL, NULL, NULL, 0, 0, '4', '3204064808700002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (396, '000396', NULL, 'WINA SAPITRI SEPTIAN', NULL, 'RANCABELUT RT 4 RW 16 PADASUKA CIMAHI TENGAH KOTA CIMAHI JAWA BARAT', '1998-06-23', NULL, NULL, NULL, 0, 0, '4', '3277026307980010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (397, '000397', NULL, 'SAHLA ANALIA ZAIN', NULL, 'JL. UNISBA XIII NO.274 RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2001-10-29', NULL, NULL, NULL, 0, 0, '4', '3204066910010004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (398, '000398', NULL, 'DIAN ALI NURDIN', NULL, 'RANCABELUT RT 4 RW 16 PADASUKA CIMAHI TENGAH KOTA CIMAHI JAWA BARAT', '1993-11-12', NULL, NULL, NULL, 0, 0, '4', '3205141112930002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (399, '000399', NULL, 'SITI AYI NURZAINAH', NULL, 'CIPARIUK RT 4 RW 27 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '1991-12-16', NULL, NULL, NULL, 0, 0, '4', '3203015612910005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (400, '000400', NULL, 'DANG ANDI RP', NULL, 'PASTEUR', '1999-11-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (401, '000401', NULL, 'TIARA ROSILIAWATI', NULL, NULL, '2001-07-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (402, '000402', NULL, 'YANTI SRI WAHYUNI', NULL, 'JL MUARA TAKUS I NO 59 PARMINDO RT 5 RW 18 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1966-07-28', NULL, NULL, NULL, 0, 0, '4', '3277016807640010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (403, '000403', NULL, 'GREN RAINA MUTIARA', NULL, 'SANGGAR INDAH BANJARAN', '1999-12-31', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (404, '000404', NULL, 'DANENDRA ANARGYA SANJAYA', NULL, 'PONDOK MULYA MELATIWANGI BLOK M16 RT 4 RW 6 MELATIWANGI CILENGKRANG BANDUNG JAWA BARAT', '2014-04-25', NULL, NULL, NULL, 0, 0, '4', '3210192504140003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (405, '000405', NULL, 'DIAMONALISA SOFIANTY', NULL, 'JL.PARAKAN RESIK NO.16 RT 1 RW 2 BATUNUNGGAL BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1969-10-22', NULL, NULL, NULL, 0, 0, '4', '3273226210690004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (406, '000406', NULL, 'MUHAMMAD RIZTAN MALAKIAN SYAH', NULL, 'JL.ANDIR GG.KEBON SAWO NO.129 RT 1 RW 10 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '2016-09-10', NULL, NULL, NULL, 0, 0, '4', '3273050910160003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (407, '000407', NULL, 'MULLA FATIMA SHADRA ', NULL, 'JL.ANDIR GG.KEBON SAWO NO.129 RT 1 RW 10 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '2021-10-21', NULL, NULL, NULL, 0, 0, '4', '3273056110210002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (408, '000408', NULL, 'ETI RUSYATI', NULL, 'KIHAPIT TIMUR GG H MANSYUR NO 37 RT 2 RW 20 LEUWIGAJAH CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1955-09-12', NULL, NULL, NULL, 0, 0, '4', '3277014912550003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (409, '000409', NULL, 'KYNAN XAQUIL PRABOWO', NULL, 'GG H MANSYUR NO.37 RT 2 RW 20 LEUWIGAJAH CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '2015-05-30', NULL, NULL, NULL, 0, 0, '4', '3277013005150005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (410, '000410', NULL, 'KEANU ABRISHAM NAZRIL PRABOWO', NULL, 'GG H MANSYUR NO.37 RT 2 RW 20 LEUWIGAJAH CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '2017-05-13', NULL, NULL, NULL, 0, 0, '4', '3277011305170005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (411, '000411', NULL, 'RYAN PRABOWO', NULL, 'GG H MANSYUR NO.37 RT 2 RW 20 LEUWIGAJAH CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1989-02-24', NULL, NULL, NULL, 0, 0, '4', '3277012402890011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (412, '000412', NULL, 'WAWAN KURNIAWAN', NULL, 'BABAKAN RT 2 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1978-05-22', NULL, NULL, NULL, 0, 0, '4', '3204062205780002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (413, '000413', NULL, 'ASHILA AZZAHRA DARMAWAN', NULL, 'JL.CIHAMPELAS NO.274 RT 1 RW 2 CIPAGANTI COBLONG KOTA BANDUNG JAWA BARAT', '2002-03-07', NULL, NULL, NULL, 0, 0, '4', '3273024307020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (414, '000414', NULL, 'SRI NUR AZIZAH', NULL, 'DUSUN JADIHARJA DESA JADIKARYA 11/04 KAB. PANGANDARAN', '2000-11-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (415, '000415', NULL, 'PARIHAT', NULL, 'KP. CIKONENG RT 1 RW 5 CIKONENG CIPARAY BANDUNG JAWA BARAT', '1969-02-17', NULL, NULL, NULL, 0, 0, '4', '3204295702680004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (416, '000416', NULL, 'ATUN MULYAWAN', NULL, 'SARIJADI BLOK 16 NO.27 RT 5 RW 7 SARIJADI SUKASARI KOTA BANDUNG JAWA BARAT', '1970-10-24', NULL, NULL, NULL, 0, 0, '4', '3273012410700002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (417, '000417', NULL, 'FANDI APRILIANTO', NULL, 'KP GUNUNG BUNTUNG RT 16 RW 5 KRAMATLABAN PADARINCANG SERANG BANTEN', '1996-03-04', NULL, NULL, NULL, 0, 0, '4', '3604290304950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (418, '000418', NULL, 'ALEENA NAIRA RAMADHANI', NULL, 'JL.JATAYU II NO.28/72 RT 1 RW 8 HUSEIN SASTRANEGARA CICENDO KOTA BANDUNG JAWA BARAT', '2016-12-06', NULL, NULL, NULL, 0, 0, '4', '3273065206160002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (419, '000419', NULL, 'SUTRISNO SETIAWAN', NULL, 'SOS KINDERDORF RT 1 RW 7 LEMBANG LEMBANG BANDUNG BARAT JAWA BARAT', '1967-04-26', NULL, NULL, NULL, 0, 0, '4', '3217012604670001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (420, '000420', NULL, 'SYAUQINA FATHIAH NURLANGGA', NULL, 'GG.TERASANA NO.136/29B RT 5 RW 3 PASIRKALIKI CICENDO KOTA BANDUNG JAWA BARAT', '2013-08-10', NULL, NULL, NULL, 0, 0, '4', '3273064810130001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (421, '000421', NULL, 'RIYAY BAKHTI YULIAR', NULL, 'PERUM. VILLA NUSANTARA BLOK A 10 RT 4 RW 8 SAYANG JATINANGOR SUMEDANG JAWA BARAT', '1987-05-07', NULL, NULL, NULL, 0, 0, '4', '3273144507870001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (422, '000422', NULL, 'ERNADY SYAODIH', NULL, 'JL.SARIMADU NO.163 BLOK 24 RT 8 RW 2 SUKAWARNA SUKAJADI KOTA BANDUNG JAWA BARAT', '1964-12-04', NULL, NULL, NULL, 0, 0, '4', '3273071204640003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (423, '000423', NULL, 'IIS FASIHAH', NULL, 'KOPO PERMAI I BLOK J NO. 21 RT 4 RW 1 SUKAMENAK MARGAHAYU BANDUNG JAWA BARAT', '1969-09-28', NULL, NULL, NULL, 0, 0, '4', '3204096809690003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (424, '000424', NULL, 'MAKMUROH SRI RAHAYU', NULL, 'JL.GOLF I/B-7 RT 4 RW 11 CISARANTEN BINA HARAPAN ARCAMANIK KOTA BANDUNG JAWA BARAT', '1951-03-14', NULL, NULL, NULL, 0, 0, '4', '3273245403510003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (425, '000425', NULL, 'SANDI BUDIMAN', NULL, 'KP. LEBAK SIUH  RT 5 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1990-11-29', NULL, NULL, NULL, 0, 0, '4', '3204062911900003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (426, '000426', NULL, 'SYAKIRA FAKHRANI', NULL, 'GG.TERASANA NO.136/29B RT 5 RW 3 PASIRKALIKI CICENDO KOTA BANDUNG JAWA BARAT', '2010-05-24', NULL, NULL, NULL, 0, 0, '4', '3273066405100002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (427, '000427', NULL, 'FAISAL MIFTAH KHAERUDIN', NULL, 'KP. CIHARALANG RT 3 RW 2 MEKARSALUYU CIMENYAN BANDUNG JAWA BARAT', '1996-02-10', NULL, NULL, NULL, 0, 0, '4', '3204060210960005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (428, '000428', NULL, 'MOHAMAD UMAR DANY', NULL, 'JL.KAWALI VII NO.5 RT 5 RW 17 ANTAPANI TENGAH ANTAPANI KOTA BANDUNG JAWA BARAT', '1962-01-24', NULL, NULL, NULL, 0, 0, '4', '3273202401620001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (429, '000429', NULL, 'SALMA NUR AFIFAH', NULL, 'JL.KAWALI VII NO.5 RT 5 RW 17 ANTAPANI TENGAH ANTAPANI KOTA BANDUNG JAWA BARAT', '1995-12-10', NULL, NULL, NULL, 0, 0, '4', '3273205210950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (430, '000430', NULL, 'MASWIAH NUR HASANAH', NULL, 'JL.MEKAR SARI RT 9 RW 17 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1990-06-25', NULL, NULL, NULL, 0, 0, '4', '3273126506900001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (431, '000431', NULL, 'ANIS RAPIQ HANIPAN', NULL, 'JL.CIPAERA SELATAN NO.90A/33 RT 1 RW 3 MALABAR LENGKONG KOTA BANDUNG JAWA BARAT', '1996-12-25', NULL, NULL, NULL, 0, 0, '4', '3273136512960001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (432, '000432', NULL, 'NURFAHMIYATI', NULL, 'JL. KAUM NO. 136 RT 3 RW 2 JAYAGIRI LEMBANG BANDUNG BARAT JAWA BARAT', '1969-03-03', NULL, NULL, NULL, 0, 0, '4', '3217014303690011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (433, '000433', NULL, 'ADINDA AULIA ZAHRA', NULL, 'JL.SAMIAJI DLM I NO.94/66 RT 11 RW 5 ARJUNA CICENDO KOTA BANDUNG JAWA BARAT', '2012-12-13', NULL, NULL, NULL, 0, 0, '4', '3273065312120001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (434, '000434', NULL, 'FARUQ RASYID ALBANNA', NULL, 'JL.SAMIAJI DLM I NO.94/66 RT 11 RW 5 ARJUNA CICENDO KOTA BANDUNG JAWA BARAT', '2014-05-05', NULL, NULL, NULL, 0, 0, '4', '3273060505140005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (435, '000435', NULL, 'HAYA ALMIRA KHAIRUNNISA', NULL, 'JL.SAMIAJI DLM I NO.94/66 RT 11 RW 5 ARJUNA CICENDO KOTA BANDUNG JAWA BARAT', '2017-10-18', NULL, NULL, NULL, 0, 0, '4', '3273065810170001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (436, '000436', NULL, 'WIDANINGRUM', NULL, 'KOMP. UNISBA NO. 2 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1960-09-07', NULL, NULL, NULL, 0, 0, '4', '3204064907600002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (437, '000437', NULL, 'NUR ANNISA HIDAYATI ZAENUDIN', NULL, 'JL. MEKAR MANAH NO. 21 PEMUKIMAN MEKAR INDAH RT 3 RW 8 CIJERAH BANDUNG KULON KOTA BANDUNG JAWA BARAT', '1995-08-05', NULL, NULL, NULL, 0, 0, '4', '3273184805950008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (438, '000438', NULL, 'ARDIANSYAH ASHRI HUSEIN', NULL, 'JL.TUBAGUS ISMAIL VIII NO.50 KAV 3 RT 2 RW 10 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1982-12-08', NULL, NULL, NULL, 0, 0, '4', '1404070812820003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (439, '000439', NULL, 'IMADUDDIN ZANKY AL-GHAZI', NULL, 'JL.TUBAGUS ISMAIL VIII NO.50 KAV 3 RT 2 RW 10 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2010-03-28', NULL, NULL, NULL, 0, 0, '4', '3273022803100001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (440, '000440', NULL, 'SALSABILA KHANZA AZ ZAHRA', NULL, 'CIPARIUK RT 4 RW 27 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '2013-07-25', NULL, NULL, NULL, 0, 0, '4', '3203016507130005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (441, '000441', NULL, 'AWO SYAMSUDIN', NULL, 'DAGO CIBURIAL', '1959-10-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (442, '000442', NULL, 'WIWI SURYATI', NULL, 'JL.CIMUNCANG NO.13 RT 1 RW 6 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1961-12-23', NULL, NULL, NULL, 0, 0, '4', '3273146312610006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (443, '000443', NULL, 'FANI SUCIYANTI', NULL, 'PESONA ASIH VILLAGE B7 JL.TEGAL KAWUNG RT 4 RW 8 CIPAGERAN CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1988-06-17', NULL, NULL, NULL, 0, 0, '4', '3203025706880015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (444, '000444', NULL, 'RIFDA SYAKURA', NULL, 'PESONA ASIH VILLAGE B7 JL.TEGAL KAWUNG RT 4 RW 8 CIPAGERAN CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '2012-03-22', NULL, NULL, NULL, 0, 0, '4', '3203026303120002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (445, '000445', NULL, 'MUHAMMAD IKRAM FIRDAUS', NULL, 'PESONA ASIH VILLAGE B7 JL.TEGAL KAWUNG RT 4 RW 8 CIPAGERAN CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '2013-12-28', NULL, NULL, NULL, 0, 0, '4', '3203022812130001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (446, '000446', NULL, 'RUFAIDA WARIDATUL FIRDAUSI', NULL, 'GRIYA MANDALA PERMAI RT 4 RW 13 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2016-09-05', NULL, NULL, NULL, 0, 0, '4', '3204064905160001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (447, '000447', NULL, 'BILLY IBRAHIM TARMIJI', NULL, 'JL.MURTAMAD 132/33 RT 5 RW 2 MALABAR LENGKONG KOTA BANDUNG JAWA BARAT', '1997-05-08', NULL, NULL, NULL, 0, 0, '4', '3273130508970002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (448, '000448', NULL, 'HILMAN AHMAD FAUZAN', NULL, 'JL. PASIRJAYA VII NO. 1 RT 3 RW 6 PASIRLUYU REGOL KOTA BANDUNG JAWA BARAT', '1991-11-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (449, '000449', NULL, 'ANNISA RANIA IRAWAN', NULL, 'JL.WINATA NO.12 RT 6 RW 4 PALEDANG LENGKONG KOTA BANDUNG JAWA BARAT', '2007-05-11', NULL, NULL, NULL, 0, 0, '4', '3273134511070001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (450, '000450', NULL, 'HAURA TAQIA INSIYAH', NULL, NULL, '2002-02-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (451, '000451', NULL, 'AMEERA ZASKIA K', NULL, 'JL. TAMANSARI BAWAH NO 19', '2013-09-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (452, '000452', NULL, 'MALKI AHMAD NASIR', NULL, 'JL. GUNTUR NO. 229', '1975-10-02', NULL, NULL, NULL, 0, 0, '4', '3205011002750007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (453, '000453', NULL, 'GISELLA NADHIRA ANDINI', NULL, 'JL. PILAR SELATAN RT 3 RW 12 CIBIRU HILIR CILEUNYI BANDUNG JAWA BARAT', '2015-02-15', NULL, NULL, NULL, 0, 0, '4', '3204055502150004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (454, '000454', NULL, 'ROSMAYANTI DEWI', NULL, 'JL. PILAR SELATAN RT 3 RW 12 CIBIRU HILIR CILEUNYI BANDUNG JAWA BARAT', '1993-01-02', NULL, NULL, NULL, 0, 0, '4', '3204064102930019', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (455, '000455', NULL, 'SITI DARA SEPTIANI', NULL, 'JL.CIBARENGKOK NO. 11 RT 2 RW 6 SUKABUNGAH SUKAJADI KOTA BANDUNG JAWA BARAT', '1993-09-18', NULL, NULL, NULL, 0, 0, '4', '3273075809930003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (456, '000456', NULL, 'NADILLA MEILENIA', NULL, 'JL. CENDRAWASIH I NO. 38 KOTA TEMBILAHAN', '2000-05-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (457, '000457', NULL, 'MUHAMMAD AISY HAFIY IFFAT', NULL, 'JL. UNISBA XIII NO.274 RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2016-05-17', NULL, NULL, NULL, 0, 0, '4', '3204061705160004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (458, '000458', NULL, 'MEGA SURYANI PUTRI', NULL, 'JL. KALENYAMIN RT 01 RW 04 ', '1999-10-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (459, '000459', NULL, 'KOKO HERYADI', NULL, 'KOMP. PERMATA BIRU BLOK W-2 NO. 109 RT 2 RW 29 CIMEKAR CILEUNYI BANDUNG JAWA BARAT', '1968-11-08', NULL, NULL, NULL, 0, 0, '4', '3204051108680014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (460, '000460', NULL, 'DANIYAH AQILA', NULL, 'KOMPLEK GRIYA BANDUNG ASRI I BLOK D. 243 RT 4 RW 14 BOJONGSOANG BOJONGSOANG BANDUNG JAWA BARAT', '2018-10-01', NULL, NULL, NULL, 0, 0, '4', '3204081001180004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (461, '000461', NULL, 'ZALFAA\' ZAAHIRA SHOFAA\'', NULL, 'JL OTTO ISKANDARDINATA NO.319 RT 3 RW 5 SOKODUWET PEKALONGAN SELATAN KOTA PEKALONGAN JAWA TENGAH', '2003-04-04', NULL, NULL, NULL, 0, 0, '4', '3375044404030002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (462, '000462', NULL, 'REGINA', NULL, NULL, '2005-09-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (463, '000463', NULL, 'NABILA RAHADATUL \'AISY', NULL, 'L.TANJUNGSARI ASRI 2 NO.9 RT 2 RW 6 ANTAPANI WETAN ANTAPANI KOTA BANDUNG JAWA BARAT', '2004-03-23', NULL, NULL, NULL, 0, 0, '4', '3204086003040008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (464, '000464', NULL, 'DIKE ANUGRAHA SYAPUTERA', NULL, 'PERUM. VILLA NUSANTARA BLOK A 10 RT 4 RW 8 SAYANG JATINANGOR SUMEDANG JAWA BARAT', '1981-11-30', NULL, NULL, NULL, 0, 0, '4', '1371113011810011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (465, '000465', NULL, 'RIYAY BAKHTI YULIAR', NULL, 'PERUM. VILLA NUSANTARA BLOK A 10 RT 4 RW 8 SAYANG JATINANGOR SUMEDANG JAWA BARAT', '1987-05-06', NULL, NULL, NULL, 0, 0, '4', '3273144507870001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (466, '000466', NULL, 'ICIH SUKARSIH', NULL, 'JL. UNISBA RAYA NO.164 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1975-04-08', NULL, NULL, NULL, 0, 0, '4', '3204064408750003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (467, '000467', NULL, 'DIKKO HAFIZ SULISTIO', NULL, 'JL. RH. ABDUL HALIM NO. 34A SUKANAMPA KOTA CIMAHI', '2000-08-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (468, '000468', NULL, 'NAZRIEL ARIA SALVABIAN', NULL, NULL, '2007-08-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (469, '000469', NULL, 'LEVINA GEBY DWI', NULL, NULL, '2001-01-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (470, '000470', NULL, 'NADRI TAJA', NULL, 'CLUSTER PESONA CIHANJUANG 4 NO.10 RT 5 RW 5 CIHANJUANG PARONGPONG BANDUNG BARAT JAWA BARAT', '1989-02-11', NULL, NULL, NULL, 0, 0, '4', '3272020211890001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (471, '000471', NULL, 'CITRA BIANTARI ALIKA', NULL, 'GG.AKUR NO.11 RT 3 RW 9 CIHAUR GEULIS CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '2008-07-04', NULL, NULL, NULL, 0, 0, '4', '3273184704080002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (472, '000472', NULL, 'NIZAR ARIFIN', NULL, 'GG.AKUR NO.11 RT 3 RW 9 CIHAUR GEULIS CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '2006-03-18', NULL, NULL, NULL, 0, 0, '4', '3273181803060001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (473, '000473', NULL, 'IRA SAFITRI', NULL, 'JL. CIHARALANG NO.31 B RT 2 RW 2 MEKARSALUYU CIMENYAN BANDUNG JAWA BARAT', '1976-11-05', NULL, NULL, NULL, 0, 0, '4', '3204065105760007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (474, '000474', NULL, 'CAECIELIA WAGIONO', NULL, 'JL.CIPAGANTI NO.117 RT 1 RW 7 PASTEUR SUKAJADI KOTA BANDUNG JAWA BARAT', '1961-07-04', NULL, NULL, NULL, 0, 0, '4', '3273074704610001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (475, '000475', NULL, 'PUTI RENOSARI', NULL, 'JL MUKODAR I NO 40 RT 4 RW 7 CIBEUREUM CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1964-04-07', NULL, NULL, NULL, 0, 0, '4', '3277014407640008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (476, '000476', NULL, 'LINLIN LINDAWATY', NULL, 'KP HAURWANGI RT 4 RW 5 HAURWANGI HAURWANGI CIANJUR JAWA BARAT', '1972-08-10', NULL, NULL, NULL, 0, 0, '4', '3203314810720002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (477, '000477', NULL, 'HANS THEO WIJAYA', NULL, 'JL GN GALUNGGUNG PERMAI 4 NO 07 RT 7 RW 16 KECAPI HARJAMUKTI KOTA CIREBON JAWA BARAT', '1997-05-26', NULL, NULL, NULL, 0, 0, '4', '3274032603970007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (478, '000478', NULL, 'RIZKYA PUTRI ANANDA', NULL, 'MELONG RAYA GG DELIMA II BLOK 5 NO 132 RT 3 RW 13 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '2004-03-18', NULL, NULL, NULL, 0, 0, '4', '3277015803040009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (479, '000479', NULL, 'FIKRI FIRDAUS', NULL, 'KP. JULANG PASAR IMORES RT 33A/09 NO. 11 KABUPATEN SUBANG', '2000-05-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (480, '000480', NULL, 'HERI PURWANTO', NULL, 'JL. BAGUSRANGIN NO. 8 RT 1 RW 7 LEBAK GEDE COBLONG KOTA BANDUNG JAWA BARAT', '1981-12-02', NULL, NULL, NULL, 0, 0, '4', '3206181608890002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (481, '000481', NULL, 'ALIIFA THUFAILA', NULL, 'JL. ARUM SARI 1 NO. 6 01/12 KIARACONDONG', '2000-01-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (482, '000482', NULL, 'RIZKI ZAKIAH', NULL, 'JL. CIHAMPELAS GG. CIMAUNG NO. 169 KOTA BANDUNG', '1998-05-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (483, '000483', NULL, 'KARTIKA SARI', NULL, 'JL DAGO POJOK NO.24/161-C RT 6 RW 5 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1984-12-21', NULL, NULL, NULL, 0, 0, '4', '3273026112840001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (484, '000484', NULL, 'ISMAN SULAEMAN', NULL, 'JL.PADASUKA NO.17 RT 3 RW 1 PADASUKA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1991-06-28', NULL, NULL, NULL, 0, 0, '4', '3273142806910002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (485, '000485', NULL, 'JANIA TRIWATI ANGGRAENI', NULL, 'JL. UNISBA X NO.242 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2006-06-26', NULL, NULL, NULL, 0, 0, '4', '3204066606060001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (486, '000486', NULL, 'MOCHAMAD FARHAN', NULL, 'JL.KEBON BIBIT UTARA NO.15B/58 RT 4 RW 10 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2007-05-01', NULL, NULL, NULL, 0, 0, '4', '3273090501070001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (487, '000487', NULL, 'UJANG MULYANA', NULL, 'JL.PAMOYANAN NO.9A/66 RT 8 RW 4 PAMOYANAN CICENDO KOTA BANDUNG JAWA BARAT', '1968-09-06', NULL, NULL, NULL, 0, 0, '4', '3273060906680002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (488, '000488', NULL, 'SELAMAT, DRS.MT', NULL, 'KOMP.GPA JL.NILEM BLOK E.27 NO.13 RT 3 RW 14 BOJONGMALAKA BALEENDAH BANDUNG JAWA BARAT', '1967-12-03', NULL, NULL, NULL, 0, 0, '4', '3204321203670011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (489, '000489', NULL, 'AYU TUTY UTAMI', NULL, 'KOMP. MEGABRATA NO.95 RT 1 RW 11 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1982-08-26', NULL, NULL, NULL, 0, 0, '4', '3273226608820003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (490, '000490', NULL, 'YULI ASLAMAWATI', NULL, 'JL. SEJAHTERA NO. 21 RT 4 RW 8 PASTEUR SUKAJADI KOTA BANDUNG JAWA BARAT', '1960-07-16', NULL, NULL, NULL, 0, 0, '4', '3273075607600003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (491, '000491', NULL, 'ADI MUHAMAD RAFLI', NULL, 'KP. KAUM KALER RT01/01 KARANG TENGAH KABUPATEN SUKABUMI', '2001-01-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (492, '000492', NULL, 'DHANIA DWINTANTIKA', NULL, NULL, '2001-06-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (493, '000493', NULL, 'SOFY SAFARINA SAIDAH', NULL, 'DS. CIOSA RT02/07 MEKAR SALUYU KOTA BANDUNG', '2001-05-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (494, '000494', NULL, 'ADIBA FAUZIAH', NULL, 'KIARA CONDONG', '2019-12-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (495, '000495', NULL, 'YUSUF MIFTAHUL ILMI', NULL, 'JL.GAGAK VII 196/144F RT 2 RW 3 SUKALUYU CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '2000-01-13', NULL, NULL, NULL, 0, 0, '4', '3273181301000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (496, '000496', NULL, 'NABILA HAMIDAH A', NULL, 'PURI DAGO SELATAN VI NO. 8', '2002-01-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (497, '000497', NULL, 'TESYA NUR HAYATRI', NULL, 'MAJALENGKA', '2001-10-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (498, '000498', NULL, 'ALESHA KINARA PUTERI PERMANA', NULL, 'JL.TERUSAN SEKOLAH NO.27 RT 6 RW 1 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '2017-07-17', NULL, NULL, NULL, 0, 0, '4', '3273165707170001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (499, '000499', NULL, 'SETIA PERMANA', NULL, 'JL.TERUSAN SEKOLAH NO.27 RT 6 RW 1 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1986-09-24', NULL, NULL, NULL, 0, 0, '4', '3273162409860010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (500, '000500', NULL, 'KIRANI RAMADHINA PUTERI PERMANA', NULL, 'JL.TERUSAN SEKOLAH NO.27 RT 6 RW 1 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '2018-12-06', NULL, NULL, NULL, 0, 0, '4', '3273165206180001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (501, '000501', NULL, 'ALIFAH FITRIANI NOORRAHMAN', NULL, 'PERUM NUANSA VALLEY REGENCY BLOK B NO. 17 RT 2 RW 2 CIKADUT CIMENYAN BANDUNG JAWA BARAT', '1986-12-06', NULL, NULL, NULL, 0, 0, '4', '3213305206860001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (502, '000502', NULL, 'AHMAD SOPIAN', NULL, 'KP. LEUWEUNG GEDE NO. 156', '1989-10-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (503, '000503', NULL, 'MEUTHIYA PUTRI', NULL, NULL, '1999-10-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (504, '000504', NULL, 'RIO HIDAYAT', NULL, 'KP. CIMERANG RT 5 RW 5 CIPATAT CIPATAT BANDUNG BARAT JAWA BARAT', '1997-09-30', NULL, NULL, NULL, 0, 0, '4', '3217073009970002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (505, '000505', NULL, 'SILVIA NURUL FATIMAH', NULL, 'PERUM CINTARAJA PERMAI , JL. MANGGIS', '2001-09-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (506, '000506', NULL, 'SALWA SITI SALSABILA', NULL, 'KP. BABAKAN CIGOROWEK RT 15 RW 3 CINTARAJA SINGAPARNA TASIKMALAYA JAWA BARAT', '2001-05-30', NULL, NULL, NULL, 0, 0, '4', '3206247005010006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (507, '000507', NULL, 'SRI BUDI HARTONO', NULL, 'KOMP. MANDALA MEKAR SAKINAH NO. 98 RT01/012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1961-06-02', NULL, NULL, NULL, 0, 0, '4', '3204060602610005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (508, '000508', NULL, 'HARNADI', NULL, 'KP. CIKONENG RT 1 RW 5 CIKONENG CIPARAY BANDUNG JAWA BARAT', '1969-01-30', NULL, NULL, NULL, 0, 0, '4', '3204293001690005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (509, '000509', NULL, 'LADIES NURSYFAH', NULL, NULL, '2001-02-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (510, '000510', NULL, 'RINI', NULL, 'JL.DAGO BARAT NO.23 RT 8 RW 5 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1976-02-01', NULL, NULL, NULL, 0, 0, '4', '3273024201760002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (511, '000511', NULL, 'MUHAMMAD KHALID ANSHARI', NULL, 'JL. BANGAU NO. 8 RT 3 RW 5 KAMPUNG MELAYU SUKAJADI KOTA PEKANBARU RIAU', '1997-06-14', NULL, NULL, NULL, 0, 0, '4', '1471011406970001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (512, '000512', NULL, 'DIANA PUJI AMBARWATI', NULL, 'PERUM BUANA RESIDENCE', '2001-03-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (513, '000513', NULL, 'MUHAMMAD RAMDAN S', NULL, NULL, '1999-12-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (514, '000514', NULL, 'DEVALDY SHAFPUTRA', NULL, 'JL. RAYA GOLF KP. SEKEPICUNG  RT 3 RW 5 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '2006-10-31', NULL, NULL, NULL, 0, 0, '4', '3211113110060004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (515, '000515', NULL, 'KHADIJAH HURYA AQSHA', NULL, 'KP.SOMPOK RT 2 RW 21 SANGKANHURIP KATAPANG BANDUNG JAWA BARAT', '2002-02-16', NULL, NULL, NULL, 0, 0, '4', '3204115602200004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (516, '000516', NULL, 'INDRIA DEWI SUBOWO', NULL, NULL, '2003-06-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (517, '000517', NULL, 'AFIF JANUAR GINATA', NULL, 'TAMAN MARCHELIA BLOK C NO.19 RT 003 RW 009 TAMAN BALOI BATAM KOTA KOTA BATAM KEPULAUAN RIAU', '2001-06-01', NULL, NULL, NULL, 0, 0, '4', '2171100601019011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (518, '000518', NULL, 'ZAYN MALIK APANDI', NULL, 'KP.CURUG DAGO RT 1 RW 8 CIUMBULEUIT CIDADAP KOTA BANDUNG JAWA BARAT', '2020-09-04', NULL, NULL, NULL, 0, 0, '4', '3273080304200003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (519, '000519', NULL, 'MARINI EKA PRASETIAWATI', NULL, 'JL.PASIR IMPUN BARAT NO.166 RT 4 RW 9 KARANG PAMULANG MANDALAJATI KOTA BANDUNG JAWA BARAT', '1989-03-20', NULL, NULL, NULL, 0, 0, '4', '3273085003980002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (520, '000520', NULL, 'SULTHAN ADITYA PRATAMA', NULL, 'PERUM DIAN ANYAR BLOK M3 NO. 19 KABUPATEN PURWAKARTA', '2000-11-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (521, '000521', NULL, 'LOISE ENDA NDILOSA GINTING', NULL, 'CINGKES RT 0 RW null CINGKES DOLOK SILAU SIMALUNGUN SUMATERA UTARA', '1998-09-24', NULL, NULL, NULL, 0, 0, '4', '1208266409980001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (522, '000522', NULL, 'FIRDA NURFADILAH', NULL, 'PERUM PDP BLOK E3/20  RT07/09 KABUPATEN KARAWANG', '2000-10-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (523, '000523', NULL, 'WAFA FAUZI FIRDAUS', NULL, 'KP. BARIBIS RT 3 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '2010-12-04', NULL, NULL, NULL, 0, 0, '4', '3204061204100004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (524, '000524', NULL, 'MOHAMAD DANI SAPUTRA', NULL, 'RANCABAYAWAK RT 2 RW 2 CISANTREN KIDUL GEDEBAGE KOTA BANDUNG JAWA BARAT', '1980-02-28', NULL, NULL, NULL, 0, 0, '4', '3273202802800005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (525, '000525', NULL, 'RESDA ALAMIYAH', NULL, 'KP. PASIR KULIT 02/07/ DS. CIBIUK KALER', '2000-08-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (526, '000526', NULL, 'MUTIARA S SADJAD', NULL, 'KOMP. PERUM DOSEN UNHAS H.15 RT 1 RW 4 TAMALANREA JAYA TAMALANREA KOTA MAKASSAR SULAWESI SELATAN', '1995-01-04', NULL, NULL, NULL, 0, 0, '4', '7371144104950002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (527, '000527', NULL, 'MUHAMMAD ALI KAORI AL- HASYIMI NASUTION', NULL, 'PSP JL. ANGGREK III BLOK B.IV /NO.7 RT 4 RW 9 PASIR PUTIH SAWANGAN KOTA DEPOK JAWA BARAT', '2020-01-22', NULL, NULL, NULL, 0, 0, '4', '3276032201200005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (528, '000528', NULL, 'QOMARUDDIN MANSOR', NULL, 'PSP JL. ANGGREK III BLOK B.IV /NO.7 RT 4 RW 9 PASIR PUTIH SAWANGAN KOTA DEPOK JAWA BARAT', '1966-01-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (529, '000529', NULL, 'UJANG SUJANA', NULL, 'KOMP. UNISBA JL. UNISBA IV NO 74 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1990-01-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (530, '000530', NULL, 'TRI KOMALA', NULL, 'JL. RAYA GOLF KP. SEKEPICUNG  RT 3 RW 5 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1986-08-03', NULL, NULL, NULL, 0, 0, '4', '3211114803860004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (531, '000531', NULL, 'FIRMAN SHAKTI FIRDAUS', NULL, 'PESONA ASIH VILLAGE B7 JL.TEGAL KAWUNG RT 4 RW 8 CIPAGERAN CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1983-03-28', NULL, NULL, NULL, 0, 0, '4', '3203022803830008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (532, '000532', NULL, 'SRI FADILAH', NULL, 'JL. UNISBA VIII NO. 155 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1971-03-01', NULL, NULL, NULL, 0, 0, '4', '3204064301710001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (533, '000533', NULL, 'ACEP ALFIAN KHOERURRIJAL', NULL, 'DESA MADURA RT 01 RW 17 KECAMATAN WANAREJA KABUPATEN CILACAP', '1999-09-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (534, '000534', NULL, 'ALMA ZAHRA SARTONO', NULL, NULL, '2002-07-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (535, '000535', NULL, 'MUHAMMAD YOGI FAJAR FATHONI', NULL, 'GG.IKHLAS NO.190/77 RT 1 RW 11 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1994-07-04', NULL, NULL, NULL, 0, 0, '4', '3273050704940002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (536, '000536', NULL, 'LISA WIDAWATI', NULL, 'JL.PAMEKASAN NO.22 RT 5 RW 8 ANTAPANI KIDUL ANTAPANI KOTA BANDUNG JAWA BARAT', '1955-09-08', NULL, NULL, NULL, 0, 0, '4', '3273204908550001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (537, '000537', NULL, 'HASNA KHALDA N', NULL, NULL, '2004-01-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (538, '000538', NULL, 'DEVY NOVIANTI', NULL, 'JL SUPLIER VIII NO.04 RT 12 RW 5 RANCAEKEK KENCANA RANCAEKEK BANDUNG JAWA BARAT', '1991-04-11', NULL, NULL, NULL, 0, 0, '4', '3204284411910005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (539, '000539', NULL, 'ASRI AMELIA', NULL, NULL, '1999-07-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (540, '000540', NULL, 'ADITIA WIRAYUDHA', NULL, 'JL. RIUNG MUNGPULUNG IB NO. 14 RT 8 RW 9 CISANTREN KIDUL GEDEBAGE KOTA BANDUNG JAWA BARAT', '1993-03-09', NULL, NULL, NULL, 0, 0, '4', '3204050309920003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (541, '000541', NULL, 'SITI HUSNA ALAWIYAH', NULL, 'KP. CIBURIAL RT 02 RW 08', '2000-09-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (542, '000542', NULL, 'HARIS FIRDAUS ALFARIZI', NULL, NULL, '2001-02-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (543, '000543', NULL, 'MEZALUNA ZAHWA', NULL, NULL, '2001-07-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (544, '000544', NULL, 'HANIF NAZMI', NULL, 'JL. INHOFTHANK GG.PERIKANAN II NO.220 RT 4 RW 5 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '2011-07-23', NULL, NULL, NULL, 0, 0, '4', '3207072307110001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (545, '000545', NULL, 'MAZAYA NUZULA DHARMAWAN PUTRI', NULL, 'PERUM NUANSA VALLEY REGENCY BLOK B NO. 17 RT 2 RW 2 CIKADUT CIMENYAN BANDUNG JAWA BARAT', '2014-07-14', NULL, NULL, NULL, 0, 0, '4', '3213305407140001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (546, '000546', NULL, 'IBRAHIM ZAIDAN', NULL, 'JL. UNISBA XIII NO.274 RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2010-11-22', NULL, NULL, NULL, 0, 0, '4', '3204062011100001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (547, '000547', NULL, 'GATOT SUPRIYO', NULL, 'KOMP.CIJAMBE INDAH JL.VIJAYA KUSUMA II NO.6 RT 3 RW 7 PASIR ENDAH UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '1979-07-15', NULL, NULL, NULL, 0, 0, '4', '3273021507790001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (548, '000548', NULL, 'RIPIRA HANIFAH', NULL, NULL, '2002-06-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (549, '000549', NULL, 'SARI MURNI SOFYAN', NULL, 'JL. MURUNG MESJID NO. 37F KOTA BANJARBARU', '1998-07-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (550, '000550', NULL, 'ISNAFAJAR TAUFIK', NULL, 'JL.DUNGUSCARIANG NO.306/79 RT 4 RW 7 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1997-03-03', NULL, NULL, NULL, 0, 0, '4', '3273050303970001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (551, '000551', NULL, 'NUNUNG NURJANAH', NULL, 'JLN. UNISBA IV NO. 80 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1974-04-13', NULL, NULL, NULL, 0, 0, '4', '3204065304740002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (552, '000552', NULL, 'ALFIYANI DISKA JULIAN DINI', NULL, 'JLN. UNISBA IV NO. 80 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2005-06-30', NULL, NULL, NULL, 0, 0, '4', '3204067006050002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (553, '000553', NULL, 'ANDI SOFYAN', NULL, 'JL.NANGKASUNI NO.100/24-A RT 5 RW 18 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1976-11-21', NULL, NULL, NULL, 0, 0, '4', '3273132111760006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (554, '000554', NULL, 'NABILAH HUMAIDAH', NULL, 'KOMP.VIJAYAKUSUMA A.8 NO.47 RT 5 RW 10 PALASARI CIBIRU KOTA BANDUNG JAWA BARAT', '2005-10-15', NULL, NULL, NULL, 0, 0, '4', '3273255910050002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (555, '000555', NULL, 'MELIA', NULL, NULL, '2000-02-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (556, '000556', NULL, 'DEDE', NULL, 'DUSUN SINDANGSARI RT 27 RW 10 SINDANGLAYA SUKAMANTRI CIAMIS JAWA BARAT', '1977-11-20', NULL, NULL, NULL, 0, 0, '4', '3207336011770003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (557, '000557', NULL, 'ELA NURMALASARI', NULL, 'JL.MERDEKA NO.22 RT 2 RW 6 BABAKAN CIAMIS SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '1992-08-18', NULL, NULL, NULL, 0, 0, '4', '3205125810920002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (558, '000558', NULL, 'ZHAFIRA TIARA ANJALI', NULL, NULL, '2001-08-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (559, '000559', NULL, 'IMAS SADIAH', NULL, 'KOMP.MANDALA MEKAR SAKINAH NO.98 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1973-05-17', NULL, NULL, NULL, 0, 0, '4', '3204065705730003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (560, '000560', NULL, 'ZAINAB ZAHIRA AZZAHRA', NULL, 'KOMP.GPA JL.NILEM BLOK E.27 NO.13 RT 3 RW 14 BOJONGMALAKA BALEENDAH BANDUNG JAWA BARAT', '1995-07-09', NULL, NULL, NULL, 0, 0, '4', '3204324709950008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (561, '000561', NULL, 'TSANIYA HAFIZHA ', NULL, 'JL.CIMUNCANG  NO.13 RT 1 RW 6 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2015-07-07', NULL, NULL, NULL, 0, 0, '4', '3273144707150001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (562, '000562', NULL, 'USEP WAHYUDIN', NULL, 'KOMP.UNISBA JL.UNISBA IV NO.74 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1958-05-10', NULL, NULL, NULL, 0, 0, '4', '3204060510580003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (563, '000563', NULL, 'ADE ROKAYAH', NULL, 'KOMP.UNISBA JL.UNISBA IV NO.74 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1966-05-22', NULL, NULL, NULL, 0, 0, '4', '3204066205660001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (564, '000564', NULL, 'INDRI UTAMI SUMARYANTI', NULL, 'PURI CIPAGERAN INDAH I BLOK H5 NO.80-81 RT 2 RW 17 TANIMULYA NGAMPRAH BANDUNG BARAT JAWA BARAT', '1982-09-04', NULL, NULL, NULL, 0, 0, '4', '3217064904820015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (565, '000565', NULL, 'NURUL FATIMAH AZZAHRA', NULL, 'JL. TAMANSARI ATAS GG. KARYALAKSANA', '2003-03-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (566, '000566', NULL, 'TUTI HARDIAH', NULL, 'JL.KUBANG SARI VII NO. 54 RT 3 RW 6 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1968-09-28', NULL, NULL, NULL, 0, 0, '4', '3273026809680010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (567, '000567', NULL, 'SYIFA ANDHIYA', NULL, 'TAMAN BUNGA CILAME C16 RT 02 RW 03', '2001-02-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (568, '000568', NULL, 'ALWAHID GOZALI', NULL, 'KP. TIPAR RT 01 RW 04 DESA HEGARMANAH', '2000-06-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (569, '000569', NULL, 'MAMAN SETIA PERMANA', NULL, 'JL.TAMANSARI BAWAH NO.20/59 RT 2 RW 20 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1958-08-28', NULL, NULL, NULL, 0, 0, '4', '3273092808580002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (570, '000570', NULL, 'RIES ARDHIAN SULTANSYAH', NULL, 'KP. SUKAMANAH RT 02 RW 03 NO. 55 KAB. BANDUNG BARAT', '2000-10-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (571, '000571', NULL, 'NENG SUSILAWATI', NULL, 'KP. KALIDEWI RT 01 RW 03', '1997-07-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (572, '000572', NULL, 'TUTUT DWIARNI SUMARYANTI', NULL, 'JL.JAGO NO.16 CIBADUYUT PERMAI RT 3 RW 2 CIBADUYUT KIDUL BOJONGLOA KIDUL KOTA BANDUNG JAWA BARAT', '1986-03-18', NULL, NULL, NULL, 0, 0, '4', '3273105803860001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (573, '000573', NULL, 'YANVATRA BAYU', NULL, 'JL.JAGO NO.16 CIBADUYUT PERMAI RT 3 RW 2 CIBADUYUT KIDUL BOJONGLOA KIDUL KOTA BANDUNG JAWA BARAT', '1987-01-26', NULL, NULL, NULL, 0, 0, '4', '3273172601870004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (574, '000574', NULL, 'ANNISA OKTAVIANI DEWI', NULL, 'JL. GOLF TIMUR VIII NO. 1 ARCAMANIK KOTA BANDUNG', '1999-10-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (575, '000575', NULL, 'SEKAR UMARA', NULL, 'JL. CICADAS', '2014-09-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (576, '000576', NULL, 'INDRA HERMANSYAH', NULL, 'CIPAHEUT KIDUL NO.85 RT 3 RW 3 CIGADUNG CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1988-09-27', NULL, NULL, NULL, 0, 0, '4', '3273222709880002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (577, '000577', NULL, 'RIZTA NATALINA WIDYANINGTYAS', NULL, 'JL.HALTEU UTARA RT 2 RW 1 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1974-12-16', NULL, NULL, NULL, 0, 0, '4', '3273055612740001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (578, '000578', NULL, 'H RIZAL SANI', NULL, 'JL. HOLTIKULTURA NO. 24 08/15 Ngamprah Bandung Barat', '1960-07-01', NULL, NULL, NULL, 0, 0, '4', '3217060701600001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (579, '000579', NULL, 'RANI BUDIMAN', NULL, 'JL. PALEM KIPAS NO. 12A', '1981-03-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (580, '000580', NULL, 'KUNTI ANDYAHSARI', NULL, 'PASIRKOJA', '1982-10-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (581, '000581', NULL, 'FANNI PUTRI DIANTINA', NULL, 'JL. CUKANG KAWUNG NO.84/149A', '1983-09-10', NULL, NULL, NULL, 0, 0, '4', '3273184910830002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (582, '000582', NULL, 'HASAN GUNAWAN', NULL, 'KP CIPADANG KALER NO.36 RT 1 RW 4 BANGBAYANG GEKBRONG CIANJUR JAWA BARAT', '2015-02-08', NULL, NULL, NULL, 0, 0, '4', '3203270208150002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (583, '000583', NULL, 'SHALIH ABRAR FAYRUZI', NULL, 'KOMP UNISBA JL UNISBA VIII NO. 160 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1999-02-10', NULL, NULL, NULL, 0, 0, '4', '3204060210990001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (584, '000584', NULL, 'MARZDEDEQ HANAN MUNAWAR', NULL, 'JL.MENTOR KOMP.LAPAN NO.55 RT 3 RW 7 SUKARAJA CICENDO KOTA BANDUNG JAWA BARAT', '2009-01-07', NULL, NULL, NULL, 0, 0, '4', '3273060307090001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (585, '000585', NULL, 'FAIZAL RAKHMAN FIKRI', NULL, 'KP. KAMASAN RT 1 RW 8 KAMASAN BANJARAN BANDUNG JAWA BARAT', '1989-02-18', NULL, NULL, NULL, 0, 0, '4', '3204131802890007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (586, '000586', NULL, 'TRIDAYANTI CAHYA MEILAND', NULL, NULL, '2002-05-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (587, '000587', NULL, 'LAELA FARIDA', NULL, 'KP. SEKEGAWIR  RT 1 RW 23 CIMENYAN CIMENYAN BANDUNG JAWA BARAT', '1978-12-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (588, '000588', NULL, 'KAUTSAR FARUQURROHMAN EKATAMA PRIBADI', NULL, 'CIBEUNYING PERMAI V NO.17 RT 5 RW 11 CIGADUNG CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '2000-02-27', NULL, NULL, NULL, 0, 0, '4', '3273182702000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (589, '000589', NULL, 'VERRA NURMALASARI', NULL, 'KOMPLEK GRIYA ASRI PASIRWANGII BLOK M 11 RT 4 RW 3 PASIRWANGI UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '1990-05-02', NULL, NULL, NULL, 0, 0, '4', '3273094502900001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (590, '000590', NULL, 'MUCHAMMAD FAISAL ABDILLAH', NULL, 'JL. CIBURIAL NO. 127 RT 3 RW 21 CILEUNYI KULON CILEUNYI BANDUNG JAWA BARAT', '1992-01-07', NULL, NULL, NULL, 0, 0, '4', '3204330107920069', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (591, '000591', NULL, 'DANISHA MIKHAYLA P', NULL, 'JL. LIGAR JAYA NO. 10 CIKUTRA', '2012-06-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (592, '000592', NULL, 'RINI ANGGRAINI', NULL, 'DUSUN CITALI RT 3 RW 1 CITALI PAMULIHAN SUMEDANG JAWA BARAT', '1992-07-09', NULL, NULL, NULL, 0, 0, '4', '3207074709920003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (593, '000593', NULL, 'FANDI UBADILLAH', NULL, 'JL.TRS.CIMUNCANG NO.40 RT 1 RW 13 PASIRLAYUNG CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1996-08-23', NULL, NULL, NULL, 0, 0, '4', '3273142308960003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (594, '000594', NULL, 'AKBARI INDRA BASUKI', NULL, 'SOBRAH RT 6 RW 2 GUNTING WONOSARI KLATEN JAWA TENGAH', '1988-10-06', NULL, NULL, NULL, 0, 0, '4', '3310151006880001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (595, '000595', NULL, 'EVA FAOZIYAH SALEH', NULL, 'KOMP GIRI SEDAYU RT 1 RW 10 LEBAKWANGI ARJASARI BANDUNG JAWA BARAT', '1991-10-11', NULL, NULL, NULL, 0, 0, '4', '3207015011910004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (596, '000596', NULL, 'VINA PUJI HANDAYANI', NULL, 'GG H ARSAD NO 38 RT 2 RW 19 CIBEUREUM CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1990-03-21', NULL, NULL, NULL, 0, 0, '4', '3277016103900012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (597, '000597', NULL, 'MUHAMMAD DESYA RIJALUDDIN', NULL, 'KOMP. UNISBA JL. UNISBA RAYA NO.96 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1993-11-10', NULL, NULL, NULL, 0, 0, '4', '3204062804960002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (598, '000598', NULL, 'IZMI NANDA NUR FADHILLA', NULL, 'PERUMAHAN UNISBA NO.83 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2000-06-30', NULL, NULL, NULL, 0, 0, '4', '3204067006000014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (599, '000599', NULL, 'SHASKI GHINA NURFAUZIYAH', NULL, 'KOMP. UNISBA JL. UNISBA VIII NO. 220 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1999-11-03', NULL, NULL, NULL, 0, 0, '4', '3273076911990003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (600, '000600', NULL, 'TASYA RADIANA BR TARIGAN', NULL, 'DUSUN III RT 3 RW 1 LUBUK ROTAN PERBAUNGAN SERDANG BEDAGAI SUMATERA UTARA', '2001-04-14', NULL, NULL, NULL, 0, 0, '4', '1218025204010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (601, '000601', NULL, 'MARWAH', NULL, 'JL. TAMANSARI NO. 5A/59 RT 04 RW 14', '1997-05-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (602, '000602', NULL, 'IRGI AHMAD ALFAHREZA', NULL, 'DESA MUNGKAL DATAR RT 04 RW 02 KABUPATEN KUNINGAN', '2001-03-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (603, '000603', NULL, 'ALMAIRA SHIDQIA', NULL, 'KOMP.UJUNGBERUNG INDAH F-12  RT 8 RW 11 CIGENDING UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '2013-08-28', NULL, NULL, NULL, 0, 0, '4', '3273266808130003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (604, '000604', NULL, 'ANNA FAUZIAH', NULL, 'KOMP.DE MARRAKESH BLOK A-4 NO.43 RT 5 RW 7 DERWATI RANCASARI KOTA BANDUNG JAWA BARAT', '1982-10-17', NULL, NULL, NULL, 0, 0, '4', '3273275710820002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (605, '000605', NULL, 'ZAHRA APRILLIA D', NULL, 'JL.KUBANG SARI VII NO. 54 RT 3 RW 6 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2001-04-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (606, '000606', NULL, 'ADITIA NURLANGGA', NULL, 'GG.TERASANA NO.136/29B RT 5 RW 3 PASIRKALIKI CICENDO KOTA BANDUNG JAWA BARAT', '1981-02-14', NULL, NULL, NULL, 0, 0, '4', '3273161412810003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (607, '000607', NULL, 'MUHAMMAD RIEFKI', NULL, 'JL KAKTUS VIII NO. 8 RANCAEKEK KENCANA', '1989-11-11', NULL, NULL, NULL, 0, 0, '4', '3273211111890002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (608, '000608', NULL, 'MUHAMMAD RESGI DANISWARA PRAMANA', NULL, 'KOMP. UNISBA JL. UNISBA III NO. 24 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2006-08-21', NULL, NULL, NULL, 0, 0, '4', '3204062108060005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (609, '000609', NULL, 'BUDI NUGRAHA', NULL, 'JL.SAMOJA DALAM NO.74/121 RT 7 RW 8 SAMOJA BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1974-07-20', NULL, NULL, NULL, 0, 0, '4', '3273122007740012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (610, '000610', NULL, 'KUSMADI', NULL, 'PERUM UNISBA JL. UNISBA IV NO. 73 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1962-11-25', NULL, NULL, NULL, 0, 0, '4', '3204062511620002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (611, '000611', NULL, 'TAZKIA SYIFA ARRAHMAH', NULL, 'KOMP.GPA JL.NILEM BLOK E.27 NO.13 RT 3 RW 14 BOJONGMALAKA BALEENDAH BANDUNG JAWA BARAT', '2001-02-12', NULL, NULL, NULL, 0, 0, '4', '3204324212010014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (612, '000612', NULL, 'ULVAH NUR\'AENI', NULL, 'KP.CIJAMBU RT 3 RW 2 CISALADA CIGOMBONG BOGOR JAWA BARAT', '1991-10-22', NULL, NULL, NULL, 0, 0, '4', '3201386210910002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (613, '000613', NULL, 'GHASSANI AULIA GUMILAR', NULL, 'JL. TERUSAN KOPO KM. 15 NO. 370 RT.03 RW 02 SOREANG, KAB. BANDUNG ', '2013-09-18', NULL, NULL, NULL, 0, 0, '4', '3279035809130001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (614, '000614', NULL, 'DR. IR. RAKHMAT CEHA,M.ENG.', NULL, 'JL. KEMBAR TIMUR 1 NO. 17 01/17 ANCOL REGOL BANDUNG', '1958-12-10', NULL, NULL, NULL, 0, 0, '4', '3273110210580001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (615, '000615', NULL, 'AZWA AQISHA DARMAWANGSA', NULL, 'JL.VILLA ASRI SELATAN NO.6/E-7 - KOMP.BUMI ASRI III RT 7 RW 10 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2014-09-09', NULL, NULL, NULL, 0, 0, '4', '3273144909140003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (616, '000616', NULL, 'YADI SUPRIADI', NULL, 'JL.ANDIR GG.KEBON SAWO NO.129 RT 1 RW 10 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1983-03-20', NULL, NULL, NULL, 0, 0, '4', '3273052003830015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (617, '000617', NULL, 'ARINA SALMA ANUMILLAH', NULL, 'JL.SOEKARNO HATTA NO.566 RT 1 RW 12 SEKEJATI BUAHBATU KOTA BANDUNG JAWA BARAT', '2009-11-24', NULL, NULL, NULL, 0, 0, '4', '3273226711090002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (618, '000618', NULL, 'UMI YUNIARNI', NULL, 'SARIJADI BLOK 24 NO.30 RT 5 RW 2 SUKAWARNA SUKAJADI KOTA BANDUNG JAWA BARAT', '1976-03-17', NULL, NULL, NULL, 0, 0, '4', '3273075706760004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (619, '000619', NULL, 'KIRANI ANJASMARA', NULL, 'KP. SUKAMANAH RT 1 RW 12 GIRIAWAS CIKAJANG GARUT JAWA BARAT', '1993-07-07', NULL, NULL, NULL, 0, 0, '4', '3205224707930001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (620, '000620', NULL, 'HAFIDZAH KIFAH ZAHIDAH', NULL, 'KP. SUKAMANAH RT 1 RW 12 GIRIAWAS CIKAJANG GARUT JAWA BARAT', '2017-02-20', NULL, NULL, NULL, 0, 0, '4', '3205226002170001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (621, '000621', NULL, 'NURUL TRESNASARI', NULL, 'PERUM CIAMPEL INDAH NO 122 RT 3 RW 8 LAKSANAMEKAR PADALARANG BANDUNG BARAT JAWA BARAT', '1985-05-10', NULL, NULL, NULL, 0, 0, '4', '3217084510850045', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (622, '000622', NULL, 'ANDIKA YUNISAR PUTRI SOEGIHONO', NULL, 'BUMI SUKO INDAH B1/43 RT 47 RW 11 SUKO SIDOARJO SIDOARJO JAWA TIMUR', '1996-06-23', NULL, NULL, NULL, 0, 0, '4', '3515086306960001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (623, '000623', NULL, 'FAJAR AWALIA YULIANTO', NULL, 'KOMP.BUMI ASRI III JL.VILLA ASRI TENGAHV-C.26 RT 2 RW 10 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1979-07-27', NULL, NULL, NULL, 0, 0, '4', '3273142407790014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (624, '000624', NULL, 'RATIH SUSANTI', NULL, 'KOMP.BUMI ASRI III JL.VILLA ASRI TENGAHV-C.26 RT 2 RW 10 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1982-01-13', NULL, NULL, NULL, 0, 0, '4', '3273145301820007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (625, '000625', NULL, 'NIMAS UTHE MUKIJATI SUTOPO', NULL, 'PERUM RANCAMANYAR INDAH B-55 RT 1 RW 22 RANCAMANYAR BALEENDAH BANDUNG JAWA BARAT', '1993-12-26', NULL, NULL, NULL, 0, 0, '4', '3204086612930001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (626, '000626', NULL, 'GHITA NABILA GUNAWAN', NULL, 'JL.SUKAMAJU NO.80/143-C RT 5 RW 10 SUKAMAJU CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2007-07-26', NULL, NULL, NULL, 0, 0, '4', '3273146607070001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (627, '000627', NULL, 'GHATHFAN MUHAMMAD GUNAWAN', NULL, 'JL.SUKAMAJU NO.80/143-C RT 5 RW 10 SUKAMAJU CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2008-01-01', NULL, NULL, NULL, 0, 0, '4', '3273140101060010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (628, '000628', NULL, 'CAECIELIA WAGIONO', NULL, 'JL.CIPAGANTI NO.117 RT 1 RW 7 PASTEUR SUKAJADI KOTA BANDUNG JAWA BARAT', '1961-07-04', NULL, NULL, NULL, 0, 0, '4', '3273074704610001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (629, '000629', NULL, 'IMA MONISA', NULL, 'JALAN JURANG GANG AKI NARI', '1989-02-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (630, '000630', NULL, 'NURITA TAURISIA D', NULL, 'KOMP PERUMAHAN BUMI SARIWANGI I BLOK A 7A RT 1 RW 16 SARIWANGI PARONGPONG BANDUNG BARAT JAWA BARAT', '1982-05-25', NULL, NULL, NULL, 0, 0, '4', '3217026505820005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (631, '000631', NULL, 'RADHIKA KIRAN HIDAYAT', NULL, 'JL.PELESIRAN NO.73 RT 3 RW 6 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2012-10-19', NULL, NULL, NULL, 0, 0, '4', '3273091910120001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (632, '000632', NULL, 'ANGGIANI DEWI RAHMAWATI', NULL, 'JL.TARUNA NO.104 RT 6 RW 2 PASIR ENDAH UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '1988-01-20', NULL, NULL, NULL, 0, 0, '4', '3273266001880001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (633, '000633', NULL, 'FIRMANSYAH', NULL, 'JL.TARUNA NO.104 RT 6 RW 2 PASIR ENDAH UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '1987-02-27', NULL, NULL, NULL, 0, 0, '4', '3271062702870004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (634, '000634', NULL, 'SENI NOVIANI', NULL, 'JL.ANDIR GG.KEBON SAWO NO.129 RT 1 RW 10 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1986-11-03', NULL, NULL, NULL, 0, 0, '4', '3273014311860003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (635, '000635', NULL, 'GENTRA MUHAMAD ALBAR', NULL, 'KOMP. UNISBA NO.210 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2003-05-11', NULL, NULL, NULL, 0, 0, '4', '3204061105030011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (636, '000636', NULL, 'KENARO ALFA DESFRIANSYAH', NULL, 'JL.PELESIRAN NO.25 / 58 RT 1 RW 5 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2009-11-28', NULL, NULL, NULL, 0, 0, '4', '3205122811090002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (637, '000637', NULL, 'ZAHWA RASKHY RAMADHAN D', NULL, 'JL.PELESIRAN NO.25 / 58 RT 1 RW 5 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2004-10-19', NULL, NULL, NULL, 0, 0, '4', '3273091910040002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (638, '000638', NULL, 'MELINDA SYAFIRA', NULL, 'JL. CARINGIN BLOK A2 NO. 17 KOTA BANDUNG', '2000-04-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (639, '000639', NULL, 'TRISNO NURPATRIO', NULL, 'JATINEGARA KAUM RT 3 RW 7 JATINEGARA KAUM PULOGADUNG KOTA ADM. JAKARTA TIMUR DKI JAKARTA', '1968-05-13', NULL, NULL, NULL, 0, 0, '4', '3175021305680011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (640, '000640', NULL, 'SYIFA ALIA RAHMAH', NULL, NULL, '2003-03-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (641, '000641', NULL, 'MUHAMMAD RULLY HABIBI T', NULL, NULL, '2002-08-31', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (642, '000642', NULL, 'MUTIA FADILAH', NULL, 'GUNUNG TUJUH NO. 12 RT 01 RW 08 KOTA TASIKMALAYA', '1999-06-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (643, '000643', NULL, 'TESA ROSMALA', NULL, 'DESA UJUNG JAYA KECAMATAN UJUNG JAWA KABUPATEN SUMEDANG', '2000-02-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (644, '000644', NULL, 'ADI SHAFRUDIN', NULL, 'JL. RAYA GOLF KP. SEKEPICUNG  RT 3 RW 5 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1985-11-06', NULL, NULL, NULL, 0, 0, '4', '3211110611850001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (645, '000645', NULL, 'MOHAMAD HUSEN FAHMI', NULL, 'JL UNISBA RAYA NO. 149 RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1961-08-30', NULL, NULL, NULL, 0, 0, '4', '3204063008610001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (646, '000646', NULL, 'KEIRA FATIMATUZAHRA', NULL, 'JL.MERDEKA NO.22 RT 2 RW 6 BABAKAN CIAMIS SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '2022-04-13', NULL, NULL, NULL, 0, 0, '4', '3273191710160006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (647, '000647', NULL, 'HELEN NOVITA', NULL, NULL, '1981-11-14', NULL, NULL, NULL, 0, 0, '4', '3215064411810064', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (648, '000648', NULL, 'NAUFAL ALIF FADILLAH', NULL, NULL, '2001-01-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (649, '000649', NULL, 'SUCI UTAMI AYUNGGA', NULL, 'GG.ADIWIRAKERTA NO.267 RT 7 RW 4 BABAKAN BABAKAN CIPARAY KOTA BANDUNG JAWA BARAT', '2000-07-14', NULL, NULL, NULL, 0, 0, '4', '3273035407000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (650, '000650', NULL, 'KENNY KANIA APRILIANI B', NULL, 'JL.TAMANSARI ATAS GG.KARYA LAKSANA NO.52/59 RT 2 RW 14 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1988-04-20', NULL, NULL, NULL, 0, 0, '4', '3273096004880001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (651, '000651', NULL, 'ATIQOTURROHMANIYYAH', NULL, 'JL. RAYA TALANG NO. 303 RT 08 RW 02 KABUPATEN TEGAL', '1998-01-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (652, '000652', NULL, 'YUAN VANI PUSPITA RACHMA', NULL, 'VILLA MUTIARA CIKARANG BLOK F3 NO. 1 KABUPATEN BEKASI', '2001-01-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (653, '000653', NULL, 'NURWAHIDA YANI', NULL, 'JL. SEKEJATI 5 NO. 3 KELURAHAN KEBUN KANGKUNG KOTA BANDUNG', '2000-04-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (654, '000654', NULL, 'DWI RATNASARI', NULL, 'KP. SUKAJAYA RT 03 RW 04 KABUPATEN KARIMUN', '2001-01-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (655, '000655', NULL, 'MAYA AMALIA OESMAN PALAPAH', NULL, 'JL.LABUAN NO.33 RT 2 RW 4 KEBON WARU BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1979-03-04', NULL, NULL, NULL, 0, 0, '4', '3273124403790001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (656, '000656', NULL, 'ANE ANDRIANA', NULL, 'JL.ACEH NO.63 RT 1 RW 1 CITARUM BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1988-09-21', NULL, NULL, NULL, 0, 0, '4', '3204286109880002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (657, '000657', NULL, 'RIZA HERNAWATI', NULL, 'KOMP.RIUNG GEDE BLOK C NO.3 RT 7 RW 14 CISANTREN KIDUL GEDEBAGE KOTA BANDUNG JAWA BARAT', '1981-01-07', NULL, NULL, NULL, 0, 0, '4', '3273234701810013', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (658, '000658', NULL, 'RITA ROSITA', NULL, 'JL.DAGO POJOK TANGGULAN NO.17 RT 9 RW 3 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1977-08-04', NULL, NULL, NULL, 0, 0, '4', '3273024408770002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (659, '000659', NULL, 'PRASETYO UTOMO', NULL, 'DSN. KRAJAN RT 2 RW 3 LEMAHIRENG BAWEN SEMARANG JAWA TENGAH', '1992-12-16', NULL, NULL, NULL, 0, 0, '4', '3322111612920002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (660, '000660', NULL, 'EVA FAUZIAH', NULL, 'KOMP. UNISBA NO.210 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1966-06-09', NULL, NULL, NULL, 0, 0, '4', '3204064906660010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (661, '000661', NULL, 'ABDUL KUDUS', NULL, 'KOMPLEK UNISBA NO.38 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1969-03-21', NULL, NULL, NULL, 0, 0, '4', '3204062103690004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (662, '000662', NULL, 'BUDI SUSANDI', NULL, 'KP.CIHIDEUNG GUDANG RT 2 RW 3 GUDANGKAHURIPAN LEMBANG BANDUNG BARAT JAWA BARAT', '1979-05-23', NULL, NULL, NULL, 0, 0, '4', '3217012305790015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (663, '000663', NULL, 'ASRI NURANISA DEWI', NULL, 'KOMP TAMAN BUKIT CIBOGO BLOK A7 NO 9 RT 3 RW 17 LEUWIGAJAH CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1993-10-29', NULL, NULL, NULL, 0, 0, '4', '3277016910930004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (664, '000664', NULL, 'AYESHA NOURA GUNAWAN', NULL, 'JL AL-FATIH III NO.8 RT 5 RW 5 CIHANJUANG PARONGPONG BANDUNG BARAT JAWA BARAT', '2019-01-08', NULL, NULL, NULL, 0, 0, '4', '3211184801190001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (665, '000665', NULL, 'FARIDA CORALIA', NULL, 'KOMP.VILA ILHAMI JL.TAMAR E11 RT 4 RW 21 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1981-01-04', NULL, NULL, NULL, 0, 0, '4', '3273094401810003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (666, '000666', NULL, 'SYAHID MUZAKKY NUR FAJAR', NULL, 'JL SUKAATI GG. SUKAMANAH IV NO 39 RT 2 RW 2 MENGGER BANDUNG KIDUL KOTA BANDUNG JAWA BARAT', '1996-11-18', NULL, NULL, NULL, 0, 0, '4', '3211051811960004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (667, '000667', NULL, 'ELIS SITI NURAKHMI', NULL, 'KOMP. UNISBA JL. UNISBA IV NO 74 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1993-05-22', NULL, NULL, NULL, 0, 0, '4', '3204066205930001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (668, '000668', NULL, 'RATIH NURFITRI', NULL, 'CIKONDANG RT 5 RW 20 SADANG SERANG COBLONG KOTA BANDUNG JAWA BARAT', '2000-05-18', NULL, NULL, NULL, 0, 0, '4', '3273025805000003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (669, '000669', NULL, 'TASYA AZZAHRA', NULL, 'JL.CIGADUNG RAYA TIMUR NO.4 RT 1 RW 9 CIGADUNG CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '2001-02-14', NULL, NULL, NULL, 0, 0, '4', '3273185402010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (670, '000670', NULL, 'FIRDA BALQISA AHMAD', NULL, 'JL HAJI MUKTI RAYA  RT 2 RW 15 CIHANJUANG PARONGPONG BANDUNG BARAT JAWA BARAT', '2001-02-13', NULL, NULL, NULL, 0, 0, '4', '3217025302010008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (671, '000671', NULL, 'NASYA AIRA FEBRIANTY', NULL, 'KP. BABAKAN RT 1 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '2009-11-19', NULL, NULL, NULL, 0, 0, '4', '3204065911090003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (672, '000672', NULL, 'INTAN WILDAN', NULL, 'KP. BABAKAN RT 1 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '2003-04-12', NULL, NULL, NULL, 0, 0, '4', '3204065204030003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (673, '000673', NULL, 'MARTINI RAHMAWATI', NULL, 'JL. BANGBAYANG NO. 16/157 D RT 3 RW 9 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1978-04-08', NULL, NULL, NULL, 0, 0, '4', '3273024804780011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (674, '000674', NULL, 'LAKSONO AGUNG PAMUNGKAS SUTOPO', NULL, 'KOMP GBA 2 BLOK J-6 NO. 18 RT 7 RW 8 CIPAGALO BOJONGSOANG BANDUNG JAWA BARAT', '1998-05-12', NULL, NULL, NULL, 0, 0, '4', '3204081205980004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (675, '000675', NULL, 'ADINDA FITRI SALSABILA', NULL, 'JL. RANCAGEDE 01/03 KEC. PAGEDANGAN KABUPATEN TANGERANG', '2000-12-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (676, '000676', NULL, 'MUHAMMAD GHAZY HUMAIDI', NULL, 'KOMP.VIJAYAKUSUMA A.8 NO.47 RT 5 RW 10 PALASARI CIBIRU KOTA BANDUNG JAWA BARAT', '2005-10-19', NULL, NULL, NULL, 0, 0, '4', '3273251910050001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (677, '000677', NULL, 'LINA MARLINA', NULL, 'KOMP. UNISBA JL. UNISBA III 39 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1964-10-17', NULL, NULL, NULL, 0, 0, '4', '3204065710660004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (678, '000678', NULL, 'DINARA ANALIA ADIBA', NULL, 'JL. UNISBA XIII NO.274 RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2019-04-05', NULL, NULL, NULL, 0, 0, '4', '3204064504190004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (679, '000679', NULL, 'DINA ROSDIANA SARI', NULL, 'JL.TITIMPLIK DALAM NO.67 RT 8 RW 3 SADANG SERANG COBLONG KOTA BANDUNG JAWA BARAT', '1989-01-02', NULL, NULL, NULL, 0, 0, '4', '3273024201890014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (680, '000680', NULL, 'ZAQI RAMDHANI', NULL, 'JL.BABAKAN CIAMIS NO.75 RT 1 RW 3 BABAKAN CIAMIS SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '1977-08-16', NULL, NULL, NULL, 0, 0, '4', '3273190306770001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (681, '000681', NULL, 'LISNAWATI', NULL, 'JL.TAMANSARI BAWAH NO.26/59 RT 4 RW 20 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1972-02-26', NULL, NULL, NULL, 0, 0, '4', '3273096602720001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (682, '000682', NULL, 'ZAENAL BADRU SALAM', NULL, 'KP CIBADIDA RT 3 RW 7 MANDALAMUKTI CIKALONGWETAN BANDUNG BARAT JAWA BARAT', '1981-01-01', NULL, NULL, NULL, 0, 0, '4', '3217040101810082', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (683, '000683', NULL, 'MIZANUL MULUK NUR SULUS', NULL, 'KAMP.CIKUTRA RT 7 RW 2 NEGLASARI CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '2002-07-18', NULL, NULL, NULL, 0, 0, '4', '3273181807020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (684, '000684', NULL, 'ASEP EDI KUSNANDAR', NULL, 'JL.TEKSTIL NO.27 RT 2 RW 1 CICADAS CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1979-10-25', NULL, NULL, NULL, 0, 0, '4', '3273122510790002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (685, '000685', NULL, 'MAIDHINA KEISHA RAHASYA', NULL, 'JL.SARI INDAH VI NO.1 RT 7 RW 12 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1995-05-29', NULL, NULL, NULL, 0, 0, '4', '3273166905950002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (686, '000686', NULL, 'WIDA DWI A', NULL, 'BLOK CITOPENG RT 5 RW 22 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1970-09-12', NULL, NULL, NULL, 0, 0, '4', '3277015209700041', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (687, '000687', NULL, 'ASKURIFAI', NULL, 'KOMP. UNISBA 10 NO.166 / 45 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1967-06-16', NULL, NULL, NULL, 0, 0, '4', '3204061606670001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (688, '000688', NULL, 'AGUS KURNIA', NULL, 'KP. PANGARENGAN RT 2 RW 2 KERTAJAYA CIRANJANG CIANJUR JAWA BARAT', '1971-04-10', NULL, NULL, NULL, 0, 0, '4', '3203051004710008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (689, '000689', NULL, 'DRA.ELLY HALIMATUSADIAH,MSI.AK', NULL, 'KOMP.TAMAN PERSADA ASRI  I BLOK.B NO.13 RT 2 RW 12 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1962-10-01', NULL, NULL, NULL, 0, 0, '4', '3273114110620004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (690, '000690', NULL, 'AKBARI INDRA BASUKI', NULL, 'SOBRAH RT 6 RW 2 GUNTING WONOSARI KLATEN JAWA TENGAH', '1988-06-10', NULL, NULL, NULL, 0, 0, '4', '3310151006880001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (691, '000691', NULL, 'MUHAMMAD KAHFI AKBARI', NULL, 'SOBRAH RT 6 RW 2 GUNTING WONOSARI KLATEN JAWA TENGAH', '2014-10-08', NULL, NULL, NULL, 0, 0, '4', '3310150810140001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (692, '000692', NULL, 'SAFIRA MARYAM AKBARI', NULL, 'SOBRAH RT 6 RW 2 GUNTING WONOSARI KLATEN JAWA TENGAH', '2021-08-03', NULL, NULL, NULL, 0, 0, '4', '3310151104140001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (693, '000693', NULL, 'THALITA RAFA AL ZASYIFA', NULL, 'PERUMAHAN BUMI BABAKAN DAMAI JL. PATIN B13', '2001-06-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (694, '000694', NULL, 'MEISIFA NURFADILAH', NULL, 'JL.PAMOYANAN NO.9A/66 RT 8 RW 4 PAMOYANAN CICENDO KOTA BANDUNG JAWA BARAT', '2001-05-07', NULL, NULL, NULL, 0, 0, '4', '3273064705010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (695, '000695', NULL, 'SITI AISYAH', NULL, 'DUSUN CIKERENCENG RT 22 RW 8 MEKARWANGI SUKAMANTRI CIAMIS JAWA BARAT', '2001-04-08', NULL, NULL, NULL, 0, 0, '4', '3207334804020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (696, '000696', NULL, 'PRISKA TRIXIE HASIM', NULL, 'JL.IR.H.JUANDA NO.10 RT 4 RW 3 CITARUM BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1993-04-10', NULL, NULL, NULL, 0, 0, '4', '3273095004930002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (697, '000697', NULL, 'RAHMAWATI', NULL, 'JL.LINGGAWASTU DLM.NO.206/25 RT 3 RW 16 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1943-11-10', NULL, NULL, NULL, 0, 0, '4', '3273095011430001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (698, '000698', NULL, 'SYLVIE KURNIASIH', NULL, NULL, '2000-06-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (699, '000699', NULL, 'ODO', NULL, 'DUSUN LEBAKBITUNG RT 33 RW 8 MEKARBAKTI PAMULIHAN SUMEDANG JAWA BARAT', '1967-04-11', NULL, NULL, NULL, 0, 0, '4', '3211131104670006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (700, '000700', NULL, 'WIDA AYU LESTARI', NULL, 'GG H MANSYUR NO.37 RT 2 RW 20 LEUWIGAJAH CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1990-06-23', NULL, NULL, NULL, 0, 0, '4', '3277016306900026', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (701, '000701', NULL, 'ANGGI AULIYA ZANETI', NULL, NULL, '2002-04-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (702, '000702', NULL, 'ZAHWA SIBA AFIZA', NULL, NULL, '2003-08-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (703, '000703', NULL, 'ADJIE WAFI', NULL, 'JL.ARIA TIMUR XII NO.9 RT 3 RW 10 CIPAMOKOLAN RANCASARI KOTA BANDUNG JAWA BARAT', '2000-02-27', NULL, NULL, NULL, 0, 0, '4', '3273232702000002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (704, '000704', NULL, 'RAMLAN SASMITA', NULL, 'JL.KOPO GG.BBK.BARU I NO.176 RT 2 RW 4 MARGASUKA BABAKAN CIPARAY KOTA BANDUNG JAWA BARAT', '1943-11-02', NULL, NULL, NULL, 0, 0, '4', '3273030211430001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (705, '000705', NULL, 'RITA GANI', NULL, 'JL.MELATI II NO.14 RT 3 RW 13 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1973-11-09', NULL, NULL, NULL, 0, 0, '4', '3273084911730002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (706, '000706', NULL, 'SOLIHAH', NULL, 'KOMP. TAMAN CILEUNYI BLOK Z NO. 30 RT 2 RW 22 CILEUNYI KULON CILEUNYI BANDUNG JAWA BARAT', '1992-05-28', NULL, NULL, NULL, 0, 0, '4', '3217156805920002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (707, '000707', NULL, 'RISMAN', NULL, 'KP. LEBAK SIUH RT 5 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1993-05-05', NULL, NULL, NULL, 0, 0, '4', '3206140505930003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (708, '000708', NULL, 'JATI NUGROHO', NULL, 'KAUMAN GANG 30 DUKUH SINGOKERTEN RT 3 RW 4 KAUMAN BATANG BATANG JAWA TENGAH', '2002-06-27', NULL, NULL, NULL, 0, 0, '4', '3325112706020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (709, '000709', NULL, 'MIFTAHUL ALAM', NULL, 'BABAKAN TENGAH RT 004 RW 003 KARSAMENAK KAWALU KOTA TASIKMALAYA JAWA BARAT', '1999-12-31', NULL, NULL, NULL, 0, 0, '4', '3278053112990004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (710, '000710', NULL, 'MEGA DUARTI', NULL, 'JL.CIHAPIT NO.9 RT 4 RW 1 CIHAPIT BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1987-05-01', NULL, NULL, NULL, 0, 0, '4', '3173034105870007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (711, '000711', NULL, 'ADAM DANISH SUJANA', NULL, 'KOMP. UNISBA JL. UNISBA IV NO 74 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2021-03-17', NULL, NULL, NULL, 0, 0, '4', '3204061703210003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (712, '000712', NULL, 'MIRAWATI SAEFUDDIN', NULL, 'KP. SUKARAME RT 5 RW 1 SINDANGPANON BANJARAN BANDUNG JAWA BARAT', '1978-09-23', NULL, NULL, NULL, 0, 0, '4', '3204136309780004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (713, '000713', NULL, 'NADHIRA BIYAN AQILA', NULL, 'PERUMAHAN UNISBA NO.83 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2011-12-15', NULL, NULL, NULL, 0, 0, '4', '3204065512110003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (714, '000714', NULL, 'WINA ERWINA', NULL, 'PERUMAHAN UNISBA NO.83 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1974-05-03', NULL, NULL, NULL, 0, 0, '4', '3204064305740002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (715, '000715', NULL, 'MARIZKA ADZANI', NULL, 'JL.GUNTUR SARI II NO.8 RT 5 RW 4 TURANGGA LENGKONG KOTA BANDUNG JAWA BARAT', '1993-03-06', NULL, NULL, NULL, 0, 0, '4', '3277024603930002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (716, '000716', NULL, 'IAN SAFTANI', NULL, 'DUSUN CITALI RT 3 RW 1 CITALI PAMULIHAN SUMEDANG JAWA BARAT', '1990-02-17', NULL, NULL, NULL, 0, 0, '4', '3211131702900003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (717, '000717', NULL, 'YUNITA SARI', NULL, 'JL.SADANG TENGAH NO.23 RT 7 RW 14 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1981-06-24', NULL, NULL, NULL, 0, 0, '4', '3273026406810002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (718, '000718', NULL, 'ASEP NANA RUKMANA', NULL, 'KOMP. UNISBA JL. UNISBA VIII NO. 220 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1967-10-18', NULL, NULL, NULL, 0, 0, '4', '3204061810670003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (719, '000719', NULL, 'ENI NURAENI NUGRAHAWATI', NULL, 'JL.KAWALI VII NO.5 RT 5 RW 17 ANTAPANI TENGAH ANTAPANI KOTA BANDUNG JAWA BARAT', '1960-02-01', NULL, NULL, NULL, 0, 0, '4', '3273204102600001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (720, '000720', NULL, 'FAHRI HAFIDZ GUMILAR', NULL, 'JL. CIHANJUANG ATAS RT 01 RW 03', '2000-08-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (721, '000721', NULL, 'FEBRI DWI YANI', NULL, 'GG. MENTENG BLK. 46 NO. 28 RT 3 RW 13 MENTENG BOGOR BARAT KOTA BOGOR JAWA BARAT', '1987-02-04', NULL, NULL, NULL, 0, 0, '4', '3271044402870016', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (722, '000722', NULL, 'UMMU KALTSUM KABALMAY', NULL, 'KOMP. PALEDANG INDAH BLOK U NO 10 RT 8 RW 11 BOJONGKUNCI PAMEUNGPEUK BANDUNG JAWA BARAT', '2007-07-11', NULL, NULL, NULL, 0, 0, '4', '3204145107070003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (723, '000723', NULL, 'DELLA ANDIANI', NULL, 'JL. BABAKAN ROHMAT RT 2 RW 2 CIMAREME NGAMPRAH BANDUNG BARAT JAWA BARAT', '1994-07-19', NULL, NULL, NULL, 0, 0, '4', '3217065907940011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (724, '000724', NULL, 'TINI SUPRIHATINI', NULL, 'JL.TAMANSARI ATAS NO.27/59 GG.KARYA LAKSANA RT 3 RW 14 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1964-09-03', NULL, NULL, NULL, 0, 0, '4', '3273094309640002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (725, '000725', NULL, 'JAJANG ROMI', NULL, 'BABAKAN SARI RT 2 RW 8 PASIR BIRU CIBIRU KOTA BANDUNG JAWA BARAT', '1972-12-11', NULL, NULL, NULL, 0, 0, '4', '3273251112720002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (726, '000726', NULL, 'RAZANUL HARIZ HABIBURRAHMAN', NULL, 'JL.ARJUNA NO.66 B RT 1 RW 8 ARJUNA CICENDO KOTA BANDUNG JAWA BARAT', '2001-12-01', NULL, NULL, NULL, 0, 0, '4', '3273060112040008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (727, '000727', NULL, 'WIDAYANTI', NULL, 'JL.TEGAL NO.1 RT 1 RW 12 ANTAPANI KIDUL ANTAPANI KOTA BANDUNG JAWA BARAT', '1974-07-27', NULL, NULL, NULL, 0, 0, '4', '3273206707740004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (728, '000728', NULL, 'HANNA QIANADHEERA', NULL, 'BATURADEN TECHNO REGENCY NO.A-4 RT 1 RW 7 MEKARMULYA RANCASARI KOTA BANDUNG JAWA BARAT', '2020-02-26', NULL, NULL, NULL, 0, 0, '4', '3273236602200001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (729, '000729', NULL, 'RALINE RAFIFAH MAEZURRA', NULL, 'KOMPLEK KCVRI VETERAN KODYA NO. 68 RT 8 RW 6 CIPAGERAN CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '2021-01-07', NULL, NULL, NULL, 0, 0, '4', '3277014701210001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (730, '000730', NULL, 'JIHAN AMIRA RAHMAN', NULL, 'JL. SUKARMA NO.234/198A RT 1 RW 3 BABAKAN ASIH BOJONGLOA KALER KOTA BANDUNG JAWA BARAT', '2015-12-30', NULL, NULL, NULL, 0, 0, '4', '3273047012150001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (731, '000731', NULL, 'ANNISAA BINTANG HAFIZH DRAJAT', NULL, 'JL.PAPANGGUNGAN NO.90 RT 5 RW 9 KEBON KANGKUNG KIARACONDONG KOTA BANDUNG JAWA BARAT', '2005-04-23', NULL, NULL, NULL, 0, 0, '4', '3273166304050011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (732, '000732', NULL, 'MOHAMAD GUNGUN NUR PAMUNGKAS', NULL, 'JL.PAPANGGUNGAN NO.90 RT 5 RW 9 KEBON KANGKUNG KIARACONDONG KOTA BANDUNG JAWA BARAT', '2013-01-14', NULL, NULL, NULL, 0, 0, '4', '3273161401130002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (733, '000733', NULL, 'SUSANDARI', NULL, 'JL.CIKUTRA BARU VI NO.12-EX20 RT 3 RW 6 NEGLASARI CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1970-02-07', NULL, NULL, NULL, 0, 0, '4', '3273184702700002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (734, '000734', NULL, 'HERAWATI', NULL, 'PASIR LUHUR. RT 5 RW 10 PADASUKA CIMENYAN BANDUNG JAWA BARAT', '1982-09-08', NULL, NULL, NULL, 0, 0, '4', '3204064809820009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (735, '000735', NULL, 'ISMET MUCHTAR NUR', NULL, 'JL.LEUWI ANYAR RAYA NO.B-10 RT 12 RW 4 SITUSAEUR BOJONGLOA KIDUL KOTA BANDUNG JAWA BARAT', '1948-04-18', NULL, NULL, NULL, 0, 0, '4', '3273201804480002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (736, '000736', NULL, 'FARIDA FADDIL', NULL, 'JL.LEUWI ANYAR RAYA NO.B-10 RT 12 RW 4 SITUSAEUR BOJONGLOA KIDUL KOTA BANDUNG JAWA BARAT', '1955-02-25', NULL, NULL, NULL, 0, 0, '4', '3273206502550001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (737, '000737', NULL, 'KANIA PUTRI MARITZA', NULL, 'JL.SARIKASO III NO.22 RT 3 RW 1 SARIJADI SUKASARI KOTA BANDUNG JAWA BARAT', '2011-05-12', NULL, NULL, NULL, 0, 0, '4', '3273015205110003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (738, '000738', NULL, 'ASEP SUGRIATNA', NULL, 'KOMPLEK UNISBA JL. UNISBA NO. 5 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1964-03-07', NULL, NULL, NULL, 0, 0, '4', '3204060703640009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (739, '000739', NULL, 'GANJAR SOMA PERMANA', NULL, 'KP. SITU TARATE 2 NO. 282 RT 8 RW 1 CANGKUANG KULON DAYEUHKOLOT BANDUNG JAWA BARAT', '1987-07-29', NULL, NULL, NULL, 0, 0, '4', '3204062906870001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (740, '000740', NULL, 'ALLYA ROOSALLYN ASSYOFA', NULL, 'JL. PERMAI RAYA NO. 6. D. RT 2 RW 7 MEKARRAHAYU MARGAASIH BANDUNG JAWA BARAT', '1990-01-04', NULL, NULL, NULL, 0, 0, '4', '1871014401900006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (741, '000741', NULL, 'DIKO WAHYU DIARDO', NULL, 'PERUM BJS-1 BLOK E-19 RT 3 RW 16 BOJONGSOANG BOJONGSOANG BANDUNG JAWA BARAT', '1985-01-02', NULL, NULL, NULL, 0, 0, '4', '3204080201850002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (742, '000742', NULL, 'MAMAN SUHERMAN', NULL, 'JL. UNISBA RAYA NO. 151 PERUM MANDALAMEKAR SAKINAH RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1960-08-31', NULL, NULL, NULL, 0, 0, '4', '3204063108600001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (743, '000743', NULL, 'DIANA WIYANTI', NULL, 'VIJAYAKUSUMA B.17 NO.15 RT 5 RW 17 CIPADUNG CIBIRU KOTA BANDUNG JAWA BARAT', '1969-01-14', NULL, NULL, NULL, 0, 0, '4', '3273255401690001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (744, '000744', NULL, 'HAFY KALIEF MAUZA', NULL, 'CIJERAH 2 BLOK 6 GG JERUK NO 150 RT 6 RW 13 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '2021-04-01', NULL, NULL, NULL, 0, 0, '4', '3277010104210001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (745, '000745', NULL, 'SAMIN RUMPAI', NULL, 'DESA SAMBIKI RT null RW null SAMBIKI OBI HALMAHERA SELATAN MALUKU UTARA', '1984-06-28', NULL, NULL, NULL, 0, 0, '4', '3273092806840001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (746, '000746', NULL, 'NENG RINY RAHMAWATI', NULL, 'JL.BARANANGSIANG NO.73/34A RT 2 RW 6 KEBON PISANG SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '1983-07-27', NULL, NULL, NULL, 0, 0, '4', '3273196707830001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (747, '000747', NULL, 'WIDYA SARI', NULL, 'GG. PERIKANAN II RT 4 RW 5 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '1977-12-22', NULL, NULL, NULL, 0, 0, '4', '3204076212770003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (748, '000748', NULL, 'IQLIMA KHAIRUNNISA TANJUNG', NULL, NULL, '2001-09-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (749, '000749', NULL, 'SANTI SENTIAWATI', NULL, 'JL DAGO POJOK RT 3 RW 3 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1990-03-14', NULL, NULL, NULL, 0, 0, '4', '3273025403900008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (750, '000750', NULL, 'BAYI NY SANTI SENTIAWATI / KAZUMI', NULL, 'JL DAGO POJOK RT 3 RW 3 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2022-06-02', NULL, NULL, NULL, 0, 0, '4', '3273023008210013', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (751, '000751', NULL, 'SITI ROMLAH SUMIATI', NULL, 'JL. UNISBA VII NO.181 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1972-10-30', NULL, NULL, NULL, 0, 0, '4', '3204067010720001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (752, '000752', NULL, 'KOMA ARIES SETIA', NULL, 'JL.IRIGASI II CIPAGALO GIRANG RT 6 RW 7 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1974-03-24', NULL, NULL, NULL, 0, 0, '4', '3273112403740004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (753, '000753', NULL, 'SITI KURAESIN', NULL, 'JL.SEKELOA UTARA NO.214-B/151-C RT 1 RW 5 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1971-12-25', NULL, NULL, NULL, 0, 0, '4', '3273026512710019', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (754, '000754', NULL, 'GITHA AULIA', NULL, 'BUMI CISAAT PRATAMA BLOK T3 KABUPATEN SUKABUMI', '2001-03-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (755, '000755', NULL, 'MUTHI\'AH HABIBATUL', NULL, NULL, '2003-09-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (756, '000756', NULL, 'EKA NURFAIZAH', NULL, NULL, '2000-04-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (757, '000757', NULL, 'DINI WULANDARI', NULL, 'JL.KANAYAKAN BARU NO.3 RT 7 RW 8 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1983-09-09', NULL, NULL, NULL, 0, 0, '4', '3273024909830001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (758, '000758', NULL, 'SHALAYSHA ZULFA FAUZIYAH', NULL, 'PANCAMARGA NO.3 RT 3 RW 12 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2003-05-05', NULL, NULL, NULL, 0, 0, '4', '3273094505030002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (759, '000759', NULL, 'AUDREY QUEENSHAKEELA NAYARA', NULL, 'BATURADEN TECHNO REGENCY NO.A-4 RT 1 RW 7 MEKARMULYA RANCASARI KOTA BANDUNG JAWA BARAT', '2014-02-26', NULL, NULL, NULL, 0, 0, '4', '3273236602140001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (760, '000760', NULL, 'KAYLA NADHIFA ALMAIRA', NULL, 'KP. LEBAK SIUH RT 5 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '2019-01-04', NULL, NULL, NULL, 0, 0, '4', '3204064401190003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (761, '000761', NULL, 'ASNI MUSTIKA RANI', NULL, 'JL.SUKAPURA GG.MELATI NO.129 RT 4 RW 2 SUKAPURA KIARACONDONG KOTA BANDUNG JAWA BARAT', '1991-03-17', NULL, NULL, NULL, 0, 0, '4', '3273165703910003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (762, '000762', NULL, 'INDRA HERDIANA', NULL, 'DUSUN BOJONGSALAWE RT 15 RW 6 KARANGJALADRI PARIGI PANGANDARAN JAWA BARAT', '1989-06-14', NULL, NULL, NULL, 0, 0, '4', '3207221406890002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (763, '000763', NULL, 'NUGRAHA RAHMAN FADHILAH', NULL, 'TASIKMALAYA', '2001-09-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (764, '000764', NULL, 'FATHUR ROCHMAN FAWZI', NULL, 'BOJONGGADOG RT 01/01', '1997-01-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (765, '000765', NULL, 'ARFANSYAH GUNAWAN PUTRA', NULL, 'JL. TAMANSARI NO. 55/56 RT 02 RW 05 KEL. LEBAK SILIWANGI KEC. COBLONG', '2017-12-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (766, '000766', NULL, 'ZENIANA GEFANDA ZETTA', NULL, 'JL.KANAYAKAN BARU NO.3 RT 7 RW 8 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2017-11-19', NULL, NULL, NULL, 0, 0, '4', '3273025911170001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (767, '000767', NULL, 'MUHAMMAD SATRIA FALDI', NULL, 'DESA KARANGMEKAR RT03/01 KABUPATEN TASIKMALAYA', '1998-09-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (768, '000768', NULL, 'DHOVI RIZAL FACHRUDIN', NULL, 'KP CIBOLANG RT 4 RW 8 CINGCIN SOREANG BANDUNG JAWA BARAT', '1995-03-21', NULL, NULL, NULL, 0, 0, '4', '3204372103950003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (769, '000769', NULL, 'SABINE FATIMAH SAYIDINA', NULL, 'JL.ECENG NO.45 RT 5 RW 2 LINGKAR SELATAN LENGKONG KOTA BANDUNG JAWA BARAT', '1999-03-22', NULL, NULL, NULL, 0, 0, '4', '3273136203990001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (770, '000770', NULL, 'MUHAMMAD FAQIH ALAWIL HADDAD', NULL, 'JL. UNISBA RAYA NO.164 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2008-11-03', NULL, NULL, NULL, 0, 0, '4', '3204060311080002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (771, '000771', NULL, 'DHIRA DWI KUSDIYANTI', NULL, 'KOP. TNI AL BLOK DD18 NO. 11 SUKAMANAH, KABUPATEN BOGOR', '1999-08-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (772, '000772', NULL, 'IRMA SUSANTI', NULL, 'KOMPLEK UNISBA NO. 158 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1974-02-20', NULL, NULL, NULL, 0, 0, '4', '3204066002740002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (773, '000773', NULL, 'ILHAM HARUMAN', NULL, 'CISITU INDAH VII NO58 RT 3 RW 4 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2000-10-22', NULL, NULL, NULL, 0, 0, '4', '3273022210000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (774, '000774', NULL, 'DIKA LUKMANA SAPUTRA', NULL, 'KOMPLEK PU CIPAGALO BLOK C NO. 169', '2000-11-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (775, '000775', NULL, 'INGKA MARDIANA PUTRI', NULL, 'DESA HAURKOLOT KECAMATAN HAURGEULIS KABUPATEN INDRAMAYU', '2001-03-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (776, '000776', NULL, 'ILMIYASA NOVARIANTO', NULL, 'KOMP.BUMI ASRI III JL.VILLA ASRI TENGAHV-C.26 RT 2 RW 10 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2010-11-17', NULL, NULL, NULL, 0, 0, '4', '3273141711100002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (777, '000777', NULL, 'ANISA FIKRIANI', NULL, NULL, '2000-12-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (778, '000778', NULL, 'FARID MUFIDI', NULL, 'JL. INHOFTHANK GG.PERIKANAN II NO.220 RT 4 RW 5 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '2001-03-30', NULL, NULL, NULL, 0, 0, '4', '3207073003010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (779, '000779', NULL, 'ALIFYA POETI NAQIYA', NULL, 'JALAN KEUANGAN NEGARA NO. 40 KOTA KUPANG', '2000-03-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (780, '000780', NULL, 'ADIBA MUTIA GUSTIANDRI SOLIHAH', NULL, 'KOMP. TAMAN CILEUNYI BLOK Z NO. 30 RT 2 RW 22 CILEUNYI KULON CILEUNYI BANDUNG JAWA BARAT', '2021-01-21', NULL, NULL, NULL, 0, 0, '4', '3204056101210001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (781, '000781', NULL, 'HAMMAM ALWI MAHFUDZ', NULL, 'JL. TRANS SUMATERA KM 09 DESA HATTA KAB. LAMPUNG SELATAN', '1999-11-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (782, '000782', NULL, 'AI SARIPUDIN', NULL, 'KP. TANGGEUNG RT 3 RW 15 BOJONGLOA RANCAEKEK BANDUNG JAWA BARAT', '1987-05-09', NULL, NULL, NULL, 0, 0, '4', '3207250905870002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (783, '000783', NULL, 'MUTIARA ANGGUN LESTARI GOFUR', NULL, 'KP.SEKEJULANG NO.223 RT 1 RW 2 CIUMBULEUIT CIDADAP KOTA BANDUNG JAWA BARAT', '1989-06-22', NULL, NULL, NULL, 0, 0, '4', '3273086206890001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (784, '000784', NULL, 'MUHAMMAD IKHSAN AL-FIQRI', NULL, 'JL.CIBUNUT NO.19 RT 6 RW 7 KEBON PISANG SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '1990-12-07', NULL, NULL, NULL, 0, 0, '4', '3273190712900003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (785, '000785', NULL, 'MOHAMAD YUSUP NURJAMAN', NULL, 'KP. CILEUNGSING RT 1 RW 11 PASAWAHAN TAROGONG KALER GARUT JAWA BARAT', '1995-07-17', NULL, NULL, NULL, 0, 0, '4', '3205041707950002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (786, '000786', NULL, 'MUHAMMAD SATRIO', NULL, 'KP BALEENDAH RT 9 RW 4 BALEENDAH BALEENDAH BANDUNG JAWA BARAT', '2001-08-17', NULL, NULL, NULL, 0, 0, '4', '3204321708010003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (787, '000787', NULL, 'WANDA HERDIANA', NULL, NULL, '2001-02-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (788, '000788', NULL, 'JUNI WALUYO', NULL, 'JL.WASTUKENCANA GG.NANGKASUNI NO.16/24A RT 2 RW 18 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1978-06-09', NULL, NULL, NULL, 0, 0, '4', '3273090906780002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (789, '000789', NULL, 'KAMAYARA ALUNA ZEA', NULL, 'GG.MERDEKALIO II NO.67/24-B RT 2 RW 19 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2021-07-25', NULL, NULL, NULL, 0, 0, '4', '3273096507210001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (790, '000790', NULL, 'SEPTIAN', NULL, 'KP.SINOM RT 4 RW 13 JATIHANDAP MANDALAJATI KOTA BANDUNG JAWA BARAT', '1991-09-17', NULL, NULL, NULL, 0, 0, '4', '3273301709910001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (791, '000791', NULL, 'QIANA ALULA ZEA', NULL, 'GG.MERDEKALIO II NO.67/24-B RT 2 RW 19 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2019-04-23', NULL, NULL, NULL, 0, 0, '4', '3273096304190001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (792, '000792', NULL, 'FAISAL MAULANA', NULL, 'JL KAPT DAMSUR GG BAYU I NO 73 RT 2 RW 4 KEBONBARU KEJAKSAN KOTA CIREBON JAWA BARAT', '1997-03-02', NULL, NULL, NULL, 0, 0, '4', '3274030203970001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (793, '000793', NULL, 'SOFWAN YUSUF', NULL, 'JL.TAMANSARI BAWAH NO.60/59 RT 5 RW 20 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1995-09-24', NULL, NULL, NULL, 0, 0, '4', '3273092409950003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (794, '000794', NULL, 'RIZKY ADE PRADANA', NULL, 'DUSUN CIKOPO KABUPATEN SUMEDANG', '2001-02-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (795, '000795', NULL, 'ALIIFAH TAQIYYAH', NULL, 'JL. PANUMBANG JAYA CIUMBULEUIT, KEBON TUJUH', '1999-06-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (796, '000796', NULL, 'AKMALUL HAKIM', NULL, 'DESA RUKOEN DAMEE KEC. BABAHROT BANDA ACEH', '1998-06-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (797, '000797', NULL, 'KIRANI RAMADHINA PUTERI PERMANA', NULL, 'JL.TERUSAN SEKOLAH NO.27 RT 6 RW 1 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '2018-06-12', NULL, NULL, NULL, 0, 0, '4', '3273165206180001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (798, '000798', NULL, 'APRILIA NURFAZA S', NULL, NULL, '2001-04-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (799, '000799', NULL, 'APRILLIA RATIH PAWESTRI', NULL, 'JL. RAYA SUKABUMI KP. PANJI DS. BITUNG KABUPATEN BOGOR', '2000-04-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (800, '000800', NULL, 'FADHILLAH AKHMAD', NULL, 'JL. YW PRAMUKA XI/H 88 RT 10 RW 13', '2000-10-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (801, '000801', NULL, 'MAYAUDLEY KINDIAR RILEZ', NULL, 'JL.KANAYAKAN BARU NO.3 RT 7 RW 8 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2010-05-09', NULL, NULL, NULL, 0, 0, '4', '3273024905100002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (802, '000802', NULL, 'HIROMASA ISHIKAWA', NULL, NULL, '1947-03-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (803, '000803', NULL, 'FADHLUL RAZAK', NULL, 'JL. TUBAGUS ISMAIL VIII NO. 60', '2001-09-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (804, '000804', NULL, 'RACHMAT KADARUSMAN', NULL, 'JL. SIRNA RASA RT 3 RW 21 CIBABAT CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1985-12-16', NULL, NULL, NULL, 0, 0, '4', '3273051612850001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (805, '000805', NULL, 'FERI DJUNAEDI', NULL, 'JL.TITIRAN DALAM I NO.17 RT 8 RW 5 SADANG SERANG COBLONG KOTA BANDUNG JAWA BARAT', '1976-11-26', NULL, NULL, NULL, 0, 0, '4', '3209392611760003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (806, '000806', NULL, 'FIRLIANA INDAH SHITAWATI', NULL, 'BUMI KOSAMBI PERMAI A3/15 RT 7 RW 3 DUREN KLARI KARAWANG JAWA BARAT', '2003-02-16', NULL, NULL, NULL, 0, 0, '4', '3215055602030001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (807, '000807', NULL, 'SALMANITA SARASDEWI KAMILA', NULL, 'JL MEKAR TANJUNG  BARAT RT 9 RW 4 TANJUNG BARAT JAGAKARSA KOTA ADM. JAKARTA SELATAN DKI JAKARTA', '2000-09-28', NULL, NULL, NULL, 0, 0, '4', '3174096810001001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (808, '000808', NULL, 'MUHAMMAD AZKA NURIL FAZA', NULL, 'KOMP. PESONA CISARANTEN INDAH NO.55 RT 10 RW 5 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '2017-07-16', NULL, NULL, NULL, 0, 0, '4', '3273141607170001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (809, '000809', NULL, 'ACHMAD JAMALUDIN', NULL, 'JL HALTEU UTARA I NO 4 RT 1 RW 2 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1993-05-01', NULL, NULL, NULL, 0, 0, '4', '3273060105920001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (810, '000810', NULL, 'HOWIE XAQUIL MAUZA', NULL, 'CIJERAH 2 BLOK 6 GG JERUK NO 150 RT 6 RW 13 MELONG CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '2019-03-31', NULL, NULL, NULL, 0, 0, '4', '3277013103190002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (811, '000811', NULL, 'AISYAH DAFFA ARTYA', NULL, 'CITRA INDAH BUKIT MENTENG B 11/22 KABUPATEN BOGOR', '2000-03-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (812, '000812', NULL, 'AQSYA SHAISTA FAIAZ', NULL, 'JL.TAMANSARI ATAS NO.27/59 GG.KARYA LAKSANA RT 3 RW 14 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2022-06-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (813, '000813', NULL, 'RANGGA DHIAULHAQ HIDAYAT', NULL, 'JL.PELESIRAN NO.73 RT 3 RW 6 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2009-07-08', NULL, NULL, NULL, 0, 0, '4', '3273090807090004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (814, '000814', NULL, 'MEY MAEMUNAH', NULL, 'JL.CETARIP KULON IV NO.16 RT 5 RW 9 KOPO BOJONGLOA KALER KOTA BANDUNG JAWA BARAT', '1982-05-16', NULL, NULL, NULL, 0, 0, '4', '3204365605820007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (815, '000815', NULL, 'HANA SUHANA', NULL, 'KP. LEBAK SIUH NO. 144 RT 5 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1968-08-06', NULL, NULL, NULL, 0, 0, '4', '3204060608680003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (816, '000816', NULL, 'MUHAMMAD ALWAN SOLAHUL', NULL, 'BABAKAN KADU KEC. MANGKUBUMI KOTA TASIKMALAYA', '1999-07-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (817, '000817', NULL, 'DIANA AFRHELIA', NULL, 'BUAH BATU REGENCY BLOK E5 NO. 11', '2000-04-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (818, '000818', NULL, 'REZA ADITYA EKA PRATAMA', NULL, 'JL.TAMANSARI ATAS NO.59/59 RT 2 RW 14 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2011-06-12', NULL, NULL, NULL, 0, 0, '4', '3273091206110001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (819, '000819', NULL, 'TEMI DAMAYANTI DJAMHOER', NULL, 'KALIJATI 13 NO. 14 ANTAPANI', '1968-09-11', NULL, NULL, NULL, 0, 0, '4', '3273205109680001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (820, '000820', NULL, 'MUHAMAD AYI JUNAEDI', NULL, 'GG.H.SUKARI NO.11 RT 6 RW 1 SUKARAJA CICENDO KOTA BANDUNG JAWA BARAT', '1972-07-30', NULL, NULL, NULL, 0, 0, '4', '3273063007720004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (821, '000821', NULL, 'ARUNIKA KAISHIFA NAHDA', NULL, 'KOMP. UNISBA V. 89 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2020-11-22', NULL, NULL, NULL, 0, 0, '4', '3204066211200001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (822, '000822', NULL, 'EKA HAPSARI', NULL, 'KP. BLOK HAWU RT 1 RW 4 BOJONGSALAM RANCAEKEK BANDUNG JAWA BARAT', '1990-07-04', NULL, NULL, NULL, 0, 0, '4', '3204284407900005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (823, '000823', NULL, 'MAJDA SHIRIN NUGRAHA', NULL, 'JL.SAMOJA DALAM NO.74/121 RT 7 RW 8 SAMOJA BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '2010-07-24', NULL, NULL, NULL, 0, 0, '4', '3273126407100003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (824, '000824', NULL, 'TARLANI', NULL, 'KP. SUKAMANAH RT 1 RW 12 GIRIAWAS CIKAJANG GARUT JAWA BARAT', '1992-02-12', NULL, NULL, NULL, 0, 0, '4', '3209281202920003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (825, '000825', NULL, 'DR.HJ. ERHAMWILDA.. DRA.. M.PD', NULL, 'JL.SAMIAJI DLM I NO.94/66 RT 11 RW 5 ARJUNA CICENDO KOTA BANDUNG JAWA BARAT', '1965-01-22', NULL, NULL, NULL, 0, 0, '4', '3217066201650001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (826, '000826', NULL, 'YUDI FERIANDI', NULL, 'JL.SAMIAJI DLM I NO.94/66 RT 11 RW 5 ARJUNA CICENDO KOTA BANDUNG JAWA BARAT', '1982-02-13', NULL, NULL, NULL, 0, 0, '4', '3273061302820009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (827, '000827', NULL, 'DEWI RATIH PUSPITA SARI', NULL, 'JL.SUKAHAJI BARU NO.20 RT 6 RW 1 SUKARASA SUKASARI KOTA BANDUNG JAWA BARAT', '1984-10-08', NULL, NULL, NULL, 0, 0, '4', '3273014810840031', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (828, '000828', NULL, 'MUHAMMAD HANIF MUSYAFFA', NULL, 'GG. PERIKANAN II RT 4 RW 5 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '1974-11-10', NULL, NULL, NULL, 0, 0, '4', '3204072212020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (829, '000829', NULL, 'DESA ASMANA PUTRA', NULL, 'JL.HAUR PANCUH II NO.B-17 RT 2 RW 4 LEBAK GEDE COBLONG KOTA BANDUNG JAWA BARAT', '1992-12-01', NULL, NULL, NULL, 0, 0, '4', '3273024112920009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (830, '000830', NULL, 'SUKARTI HILMI MANAN', NULL, 'JL. SARIMADU NO.66 RT 6 RW 1 SUKAWARNA SUKAJADI KOTA BANDUNG JAWA BARAT', '1949-02-15', NULL, NULL, NULL, 0, 0, '4', '3273075502490007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (831, '000831', NULL, 'SALMA NADIA NURROHMAH', NULL, 'JL  KEBON KOPI GG PARAJI NO 83 RT 2 RW 5 CIBEUREUM CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '2004-04-26', NULL, NULL, NULL, 0, 0, '4', '3277016804030002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (832, '000832', NULL, 'AGUNG MOCH FAIZAL', NULL, 'KOMPLEK UNISBA JL. UNISBA RAYA NO. 121 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1977-12-11', NULL, NULL, NULL, 0, 0, '4', '3204061211770014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (833, '000833', NULL, 'SOFFI SUNASAH', NULL, 'KOMPLEK UNISBA JL. UNISBA RAYA NO. 121 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1979-01-15', NULL, NULL, NULL, 0, 0, '4', '3204065501790014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (834, '000834', NULL, 'NANANG AHMAD FIRDAUSI', NULL, 'JL. PASIRJAYA VII NO. 1 RT 3 RW 6 PASIRLUYU REGOL KOTA BANDUNG JAWA BARAT', '1967-09-30', NULL, NULL, NULL, 0, 0, '4', '3273112411640001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (835, '000835', NULL, 'YANDI MARYANDI, S.HI.MAG', NULL, 'KP. BOJONG KALONG RT 2 RW 2 SUMBERSARI CIPARAY BANDUNG JAWA BARAT', '1985-09-14', NULL, NULL, NULL, 0, 0, '4', '3204291409850003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (836, '000836', NULL, 'MOCHAMAD FAZA NALENDRA', NULL, 'KOMP. UNISBA NO.210 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2007-01-27', NULL, NULL, NULL, 0, 0, '4', '3204062701070003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (837, '000837', NULL, 'IHAB ZAHY', NULL, 'JL.ARIA TIMUR XII NO.9 RT 3 RW 10 CIPAMOKOLAN RANCASARI KOTA BANDUNG JAWA BARAT', '2007-04-07', NULL, NULL, NULL, 0, 0, '4', '3273230704070008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (838, '000838', NULL, 'ATIQAH SUMIRAH', NULL, 'JL. PANUMBANG JAYA KEBON TUJUH BAWAH NO. 2 RT 02 RW 04 CIUMBULEUIT', '1964-04-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (839, '000839', NULL, 'SALMA HASNA ZULFA', NULL, 'GRIYA ALAM LEMBANG BLOK H NO 14-15 RT 02 RW 08 CIKOLE LEMBANG', '1998-02-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (840, '000840', NULL, 'YUSRAN MUHAMAD TAMIM WIJAYA', NULL, 'JL. CIBUNUT NO. 216/34B RT 5 RW 11 KEBON PISANG SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '2010-08-02', NULL, NULL, NULL, 0, 0, '4', '3273190208100002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (841, '000841', NULL, 'NOER FITRIANI PRAKOSA', NULL, 'PERUM BJS-1 BLOK E-19 RT 3 RW 16 BOJONGSOANG BOJONGSOANG BANDUNG JAWA BARAT', '1989-05-10', NULL, NULL, NULL, 0, 0, '4', '3274055005890006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (842, '000842', NULL, 'LILIS KUSMIATI', NULL, 'KP.ARJASARI RT 3 RW 5 ARJASARI ARJASARI BANDUNG JAWA BARAT', '1972-08-17', NULL, NULL, NULL, 0, 0, '4', '3204165708720014', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (843, '000843', NULL, 'HANAN MEISYA', NULL, 'PANCAMARGA RT 03 RW 12', '2018-05-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (844, '000844', NULL, 'MILKA NURUL FAUZIAH', NULL, NULL, '2000-05-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (845, '000845', NULL, 'QONITA ALFILIYANTI', NULL, 'JL. CIMUNCANG RT 1 RW 6 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1988-07-25', NULL, NULL, NULL, 0, 0, '4', '3273146507880004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (846, '000846', NULL, 'DANDI MAULANA', NULL, 'KP. SUKAJADI RT 04 RW 08 KEC. CIBALIUNG', '2000-10-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (847, '000847', NULL, 'TRIE ISABELLA WULANDARI', NULL, 'JL. DAGO POJOK NO. 23/159D KOTA BANDUNG', '2000-06-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (848, '000848', NULL, 'AMI SITI AMINAH', NULL, 'KP CIPADANG KALER NO.36 RT 1 RW 4 BANGBAYANG GEKBRONG CIANJUR JAWA BARAT', '1995-07-01', NULL, NULL, NULL, 0, 0, '4', '3203274107950027', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (849, '000849', NULL, 'MUTIARA SYOBA\'AH', NULL, 'JL.JAMIKA LAMA NO.72 RT 3 RW 9 SUKAHAJI BABAKAN CIPARAY KOTA BANDUNG JAWA BARAT', '1996-03-02', NULL, NULL, NULL, 0, 0, '4', '3273034203960009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (850, '000850', NULL, 'WATI KARMILA', NULL, 'JL. UNISBA X NO.242 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1978-07-03', NULL, NULL, NULL, 0, 0, '4', '3204064307780001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (851, '000851', NULL, 'RIAS FADHILA BINURILLAH', NULL, 'JL.ANTASARI V NO.1 RT 1 RW 17 ANTAPANI KIDUL ANTAPANI KOTA BANDUNG JAWA BARAT', '1998-02-26', NULL, NULL, NULL, 0, 0, '4', '3273206602980002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (852, '000852', NULL, 'SYAFITRI NOER FATHI', NULL, 'JL. BANGBAYANG NO. 16/157 D RT 3 RW 9 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2003-12-07', NULL, NULL, NULL, 0, 0, '4', '3273024712030010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (853, '000853', NULL, 'DIDAH HAMIDAH', NULL, 'KP CICADAS DESA SUKARESMI KEC. CIKARANG KOTA BEKASI', '2000-10-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (854, '000854', NULL, 'NAZRIEL MUFTI', NULL, NULL, '2002-01-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (855, '000855', NULL, 'SASKIA TULAIL', NULL, 'DUSUN CIGOBANG DESA TEGALURUNG', '2001-10-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (856, '000856', NULL, 'ALVIANA NURUL H', NULL, 'JL. SAYATI HILIR RT 01 RW 08', '2001-12-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (857, '000857', NULL, 'SETIA PERMANA TINGAL', NULL, 'PERUMAHAN PURI SAGALAHERANG BLOK 1 NO. 12 RT 5 RW 6 SAGALAHERANG KIDUL SAGALAHERANG SUBANG JAWA BARAT', '2000-11-09', NULL, NULL, NULL, 0, 0, '4', '3213010811000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (858, '000858', NULL, 'NAYLA FAIHA ARDANI', NULL, 'JL.LINGGAWASTU NO.305/25-A RT 5 RW 16 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2017-08-19', NULL, NULL, NULL, 0, 0, '4', '3273095908170001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (859, '000859', NULL, 'ADE ROKOYAH', NULL, 'JL.TAMANSARI BAWAH NO.1-E/59 RT 1 RW 20 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1975-12-23', NULL, NULL, NULL, 0, 0, '4', '3203026312750001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (860, '000860', NULL, 'ROSI SRI ISTATI', NULL, 'JL.CISITU INDAH VI NO.196 RT 6 RW 4 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1978-01-08', NULL, NULL, NULL, 0, 0, '4', '3273024801780011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (861, '000861', NULL, 'TIRTHAWAN TANADE', NULL, 'JL. IBU INGGIT GANARSIR NO. 39 RT 3 RW 1 PUNGKUR REGOL KOTA BANDUNG JAWA BARAT', '1961-08-31', NULL, NULL, NULL, 0, 0, '4', '3204063108610003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (862, '000862', NULL, 'WILDA NURBAYANI', NULL, 'JL. BURUJUL 1 NO. 31', '1997-11-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (863, '000863', NULL, 'HASNA KHAIRUNNISA', NULL, 'PASIR LUHUR. RT 5 RW 10 PADASUKA CIMENYAN BANDUNG JAWA BARAT', '2015-02-17', NULL, NULL, NULL, 0, 0, '4', '3204065702150002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (864, '000864', NULL, 'TIARA AULIA PUTRI', NULL, 'JL. JAMIKA GANG BAHKARSO', '2000-11-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (865, '000865', NULL, 'ZIRZI SOFWAN', NULL, NULL, '1967-05-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (866, '000866', NULL, 'ATE RUKMANA', NULL, 'JL.CARINGIN GG.LUMBUNG I RT 5 RW 3 BABAKAN CIPARAY BABAKAN CIPARAY KOTA BANDUNG JAWA BARAT', '1968-06-07', NULL, NULL, NULL, 0, 0, '4', '3204320706680007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (867, '000867', NULL, 'YUSUF ANBAR FIRDAUSI', NULL, 'KOMP UNISBA JL UNISBA VIII NO. 160 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1993-04-08', NULL, NULL, NULL, 0, 0, '4', '3204060804930002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (868, '000868', NULL, 'DEWI PUSPAWATI', NULL, 'GG.CICENDO NO.1 RT 4 RW 2 BABAKAN CIAMIS SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '1972-05-09', NULL, NULL, NULL, 0, 0, '4', '3273194905720002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (869, '000869', NULL, 'WAFI AHMAD', NULL, 'GG. MERDEKALIO NO. 67/24B', '2006-07-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (870, '000870', NULL, 'BINTANG M ZULADHA TORIYAN', NULL, NULL, '2002-02-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (871, '000871', NULL, 'UNDANG KAMALUDIN', NULL, 'KP. BARIBIS RT 3 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1972-10-09', NULL, NULL, NULL, 0, 0, '4', '3204060910720002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (872, '000872', NULL, 'TINEU SYADIAH', NULL, NULL, '2001-08-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (873, '000873', NULL, 'YATINI', NULL, 'JL.CISITU INDAH V DALAM NO.139-A RT 7 RW 4 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1963-10-14', NULL, NULL, NULL, 0, 0, '4', '3273025410630001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (874, '000874', NULL, 'RISMA IKLIMA WIJAYA', NULL, 'JL.AWI BITUNG NO.44 RT 1 RW 7 CICADAS CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2015-04-22', NULL, NULL, NULL, 0, 0, '4', '3273146204150002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (875, '000875', NULL, 'SYIFA KHARENINA NUR', NULL, NULL, '2000-12-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (876, '000876', NULL, 'ENOH', NULL, 'KP. PASANTREN RT 3 RW 17 CIMEKAR CILEUNYI BANDUNG JAWA BARAT', '1967-01-17', NULL, NULL, NULL, 0, 0, '4', '3204051701670003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (877, '000877', NULL, 'SUSI SUSILAWATI', NULL, NULL, '2001-03-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (878, '000878', NULL, 'ALDINA AULIA HELENA', NULL, 'KP LEMBANG JAMBE RT 07 RW 11 DESA BOJONGLOA KAB. BANDUNG', '2001-06-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (879, '000879', NULL, 'MUHAMMAD IRFAN', NULL, 'DUSUN CITALI RT 2 RW 1 CITALI PAMULIHAN SUMEDANG JAWA BARAT', '1994-09-08', NULL, NULL, NULL, 0, 0, '4', '3211130809940003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (880, '000880', NULL, 'IYAN HENDRAYANA', NULL, 'KP. LEBAK SIUH RT 5 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1979-10-25', NULL, NULL, NULL, 0, 0, '4', '3204062510790004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (881, '000881', NULL, 'EEN YUKAESIH', NULL, 'JL.TAMANSARI BAWAH NO.20/59 RT 2 RW 20 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1966-09-02', NULL, NULL, NULL, 0, 0, '4', '1809084209660001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (882, '000882', NULL, 'ARIF FAUZI', NULL, 'JL. MARGALUYU NO. 44 RT 1 RW 2 CIMAHI CIMAHI TENGAH KOTA CIMAHI JAWA BARAT', '1992-04-15', NULL, NULL, NULL, 0, 0, '4', '3277021504920007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (883, '000883', NULL, 'RISDA KURNIAWATI', NULL, 'KP CIKAWUNG', '1999-10-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (884, '000884', NULL, 'DZALFA TSALSTA KAMILAH', NULL, NULL, '2002-12-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (885, '000885', NULL, 'IRIANTI DEWAYANA SOERAWIKARTA', NULL, 'JL. UNISBA RAYA NO. 151 PERUM MANDALAMEKAR SAKINAH RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1960-03-07', NULL, NULL, NULL, 0, 0, '4', '3204064703600003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (886, '000886', NULL, 'AKMAL FAWWAZ DHIYA', NULL, 'PRIMA HARAPAN REGENCY BLOK C5 NO. 18', '2002-01-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (887, '000887', NULL, 'MUHAMMAD KHALIFMAN', NULL, 'MUTIARA BOGOR RAYA BLOK D1/17 RT 04 RW 15', '2001-06-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (888, '000888', NULL, 'NUR AZIZAH HASANAH', NULL, 'DUSUN I RT 8 RW null JATI MULYO JATI AGUNG LAMPUNG SELATAN LAMPUNG', '2000-12-11', NULL, NULL, NULL, 0, 0, '4', '1871065112000005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (889, '000889', NULL, 'HEVI ROSDIANA', NULL, 'KP CIMANGGU RT 15 RW 5 CITUMENGGUNG BOJONG PANDEGLANG BANTEN', '2001-03-08', NULL, NULL, NULL, 0, 0, '4', '3601104803010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (890, '000890', NULL, 'RIZKY ALHAMDI', NULL, 'JL.TAMASARI BAWAH NO.95/59 RT 6 RW 20 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1999-10-07', NULL, NULL, NULL, 0, 0, '4', '3273090710990003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (891, '000891', NULL, 'BERNADITTA PUTRI', NULL, 'JL.TAMASARI BAWAH NO.95/59 RT 6 RW 20 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2001-06-26', NULL, NULL, NULL, 0, 0, '4', '3273096606010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (892, '000892', NULL, 'FASHA FADILLAH FAUZIAH', NULL, 'JL. MARGAMULYA NO.35 RT 1 RW 19 CITEUREUP CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1993-03-16', NULL, NULL, NULL, 0, 0, '4', '3273185603930005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (893, '000893', NULL, 'MACHARANY AGUSTINI WAHYUDIN', NULL, 'KOMP.UNISBA JL.UNISBA IV NO.74 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2003-08-06', NULL, NULL, NULL, 0, 0, '4', '3204064608030002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (894, '000894', NULL, 'ALENA ALYA RAMADHANI MARDIAWAN', NULL, 'JL CIBANGKONG 99/120 RT 5 RW 8 CIBANGKONG BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '2012-07-30', NULL, NULL, NULL, 0, 0, '4', '3273127007120004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (895, '000895', NULL, 'CHEPI ALI FIRMAN Z.SH.MH', NULL, 'JL. MAMAYUDA NO. 11 RT 3 RW 8 DAYEUHKOLOT DAYEUHKOLOT BANDUNG JAWA BARAT', '1966-12-08', NULL, NULL, NULL, 0, 0, '4', '3204120812660003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (896, '000896', NULL, 'SOPHIA NOVITA', NULL, 'JL.CIHAMPELAS NO.274 RT 1 RW 2 CIPAGANTI COBLONG KOTA BANDUNG JAWA BARAT', '1993-11-18', NULL, NULL, NULL, 0, 0, '4', '3273065811940003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (897, '000897', NULL, 'NAUFAL SHOLAHUDIN RAHMAN', NULL, NULL, '2001-10-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (898, '000898', NULL, 'MUHAMMAD BAGAS HAMIZAN PRASETYO', NULL, 'JATAYU II NO.28/72 RT 1 RW 8 HUSEIN SASTRANEGARA CICENDO KOTA BANDUNG JAWA BARAT', '2015-07-01', NULL, NULL, NULL, 0, 0, '4', '3273060107150002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (899, '000899', NULL, 'BAYU RYANDITO MAHITA', NULL, 'JL.SATURNUS UTARA NO.21 RT 1 RW 9 MANJAHLEGA RANCASARI KOTA BANDUNG JAWA BARAT', '1991-07-28', NULL, NULL, NULL, 0, 0, '4', '3273232807910001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (900, '000900', NULL, 'CHINTYA PUTRI PERTIWI', NULL, 'JL.DAGO BARAT NO.18 RT 8 RW 5 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1992-09-15', NULL, NULL, NULL, 0, 0, '4', '3213065509920002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (901, '000901', NULL, 'ALDA ALDILA RIYADI', NULL, 'KP. BATURENGAT HILIR RT 05 RW 08 KABUPATEN BANDUNG', '2000-07-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (902, '000902', NULL, 'MUHAMAD FAUZAN AL BARIQ', NULL, 'GG. PERIKANAN II RT 4 RW 5 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '2008-03-08', NULL, NULL, NULL, 0, 0, '4', '3204070803080001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (903, '000903', NULL, 'TINNE SUSINI', NULL, 'PANORAMA BLOK P-51 JATINANGOR', '1959-08-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (904, '000904', NULL, 'FAUZI RAMDANI', NULL, 'BUMI DIPASENA JAYA BLOK 06 JALUR 17 NO. 06 KABUPATEN TULANG BAWANG', '1996-12-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (905, '000905', NULL, 'MOCHAMAD MALIK AKBAR ROHANDI', NULL, 'KOMPLEK PASIR POGOR INDAH BLOK RN 06 RT 4 RW 9 MEKARMULYA RANCASARI KOTA BANDUNG JAWA BARAT', '1986-11-03', NULL, NULL, NULL, 0, 0, '4', '3273230311860004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (906, '000906', NULL, 'SYAUKI ALMAN ALRESCHA NURLANGGA', NULL, 'GG.TERASANA NO.136/29B RT 5 RW 3 PASIRKALIKI CICENDO KOTA BANDUNG JAWA BARAT', '2017-05-07', NULL, NULL, NULL, 0, 0, '4', '3273060705170003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (907, '000907', NULL, 'KANAYA ALIFA SHANUM', NULL, 'KOMP. PERMATA BIRU BLOK K NO. 56 RT 009 RW 015 CINUNUK CILEUNYI BANDUNG JAWA BARAT', '2022-03-31', NULL, NULL, NULL, 0, 0, '4', '3204057103220001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (908, '000908', NULL, 'SAIFUL ISLAM', NULL, NULL, '2002-11-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (909, '000909', NULL, 'SOFI ANDRIANI', NULL, NULL, '2002-12-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (910, '000910', NULL, 'RAIDO AQLAN', NULL, 'JL.TAMANSARI BAWAH NO.83/59 RT 008 RW 020 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2011-03-29', NULL, NULL, NULL, 0, 0, '4', '3273092903110001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (911, '000911', NULL, 'MULKI ARAF RAMDAN', NULL, 'GARUT', '2000-12-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (912, '000912', NULL, 'NAJWA SAFIRA', NULL, NULL, '2004-04-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (913, '000913', NULL, 'AMINY AISYAH', NULL, 'PERUMAHAN BUANA VIEW BLOK ANGGREK KOTA BATAM', '2000-07-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (914, '000914', NULL, 'AGUS IMAN', NULL, 'JL. MERDEKA NO.68 RT 1 RW 1 CITARUM BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1973-04-01', NULL, NULL, NULL, 0, 0, '4', '6471030104730005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (915, '000915', NULL, 'KYAN JATHI ANGGARASA HERDIANA', NULL, 'JL.PELESIRAN VI NO.32/25 RT 003 RW 006 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2007-01-01', NULL, NULL, NULL, 0, 0, '4', '3273090101070002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (916, '000916', NULL, 'AYI SOBARNA', NULL, 'KP. CILEUNYI RT 003 RW 023 CILEUNYI KULON CILEUNYI BANDUNG JAWA BARAT', '1969-09-20', NULL, NULL, NULL, 0, 0, '4', '3211152009690006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (917, '000917', NULL, 'ROSINTA', NULL, 'JL. BAGUSRANGIN NO. 8 RT 1 RW 7 LEBAK GEDE COBLONG KOTA BANDUNG JAWA BARAT', '1987-06-17', NULL, NULL, NULL, 0, 0, '4', '3206185706870003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (918, '000918', NULL, 'LARASATI SOFIYANDINI', NULL, 'JL. VETERAN GG. DURIAN NO. 128 PANGKAL KAB. BELITUNG', '2001-11-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (919, '000919', NULL, 'NOPIAN SUKMANA', NULL, 'KP. SINDANGLAKA RT 01 RW 02 CIANJUR', '2000-09-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (920, '000920', NULL, 'R.A. WULAN RAMA DINA', NULL, 'DESA NAPAL LICIN, NAPAL LICIN ULU RAWAS MUSI RAWAS UTARA SUMATERA SELATAN', '2001-02-14', NULL, NULL, NULL, 0, 0, '4', '1605065402010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (921, '000921', NULL, 'THORIQ AL JIHAD', NULL, 'JL  KEBON KOPI GG PARAJI NO 83 RT 2 RW 5 CIBEUREUM CIMAHI SELATAN KOTA CIMAHI JAWA BARAT', '1999-08-05', NULL, NULL, NULL, 0, 0, '4', '3277010508990018', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (922, '000922', NULL, 'AJENG AGUSTINA N', NULL, NULL, '2002-03-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (923, '000923', NULL, 'RAHMA WITA', NULL, NULL, '2001-12-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (924, '000924', NULL, 'MUHAMMAD AFFAN N', NULL, NULL, '2001-09-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (925, '000925', NULL, 'HAFIINA MIN HAULI ARSYI', NULL, 'JL.TAMANSARI BAWAH NO.77/59 RT 005 RW 020 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2013-07-07', NULL, NULL, NULL, 0, 0, '4', '3273094707130001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (926, '000926', NULL, 'IZZA MEISYA S', NULL, NULL, '2002-08-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (927, '000927', NULL, 'NENENG MUSTIKA SARIPAH', NULL, 'KP. CIBUNAR RT 002 RW 004 CIBUNAR MALANGBONG GARUT JAWA BARAT', '1996-05-07', NULL, NULL, NULL, 0, 0, '4', '3205144705960002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (928, '000928', NULL, 'FITRI EKA WULANDARI', NULL, 'JL.KALIANDRA E.10A MITRA DAGO PARAHYANGAN RT 2 RW 11 ANTAPANI WETAN ANTAPANI KOTA BANDUNG JAWA BARAT', '1997-08-17', NULL, NULL, NULL, 0, 0, '4', '3273205708970002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (929, '000929', NULL, 'RAFFASYA ALESHA ZAYNA', NULL, 'KOMP.VILA ILHAMI JL.TAMAR E11 RT 004 RW 021 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '2017-03-03', NULL, NULL, NULL, 0, 0, '4', '3273224303170003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (930, '000930', NULL, 'SYAHRUL APRIYANDI', NULL, 'KP SINAR RASA RT 001 RW 006 PAMALAYAN CISEWU GARUT JAWA BARAT', '2000-04-04', NULL, NULL, NULL, 0, 0, '4', '3205350404000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (931, '000931', NULL, 'MOCHAMAD FATHAN ALFARIZKI', NULL, 'KP. CIRATEUN PENTAS RT 001 RW 013 WANGUNSARI LEMBANG BANDUNG BARAT JAWA BARAT', '2021-01-22', NULL, NULL, NULL, 0, 0, '4', '3217012201210003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (932, '000932', NULL, 'MUHAMMAD FADHEL HAQ', NULL, 'JL.MELATI V NO.162 PERUMNAS RT 040 RW 006 CIPORANG KUNINGAN KUNINGAN JAWA BARAT', '2001-03-09', NULL, NULL, NULL, 0, 0, '4', '6171010903010012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (933, '000933', NULL, 'MUHAMMAD AZMI', NULL, NULL, '1999-10-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (934, '000934', NULL, 'JENI YUSUP WIJANA', NULL, NULL, '2000-07-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (935, '000935', NULL, 'ALEENA PUTRI', NULL, 'JL UNISBA RAYA NO. 56 RT. 02/12 MANDAKA MEKAR KAB. BANDUNG', '2019-08-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (936, '000936', NULL, 'TAMIRA NAILA RAFIFASHA', NULL, NULL, '2000-07-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (937, '000937', NULL, 'M RIZKI MAULANA', NULL, NULL, '2000-03-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (938, '000938', NULL, 'SUKRON NURHADI', NULL, NULL, '2003-09-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (939, '000939', NULL, 'SALSABILA NUR ARYANI', NULL, NULL, '2000-07-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (940, '000940', NULL, 'ALMA YULISTIA FADHILAH', NULL, NULL, '2001-09-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (941, '000941', NULL, 'YETI SUMIATI', NULL, 'JL.SEKELOA NO.1-C/152-C RT 3 RW 2 LEBAK GEDE COBLONG KOTA BANDUNG JAWA BARAT', '1974-05-01', NULL, NULL, NULL, 0, 0, '4', '3273024105740002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (942, '000942', NULL, 'ARSYILA ANANDITA PUTRI', NULL, 'KP. BLOK HAWU RT 001 RW 004 BOJONGSALAM RANCAEKEK BANDUNG JAWA BARAT', '2017-07-19', NULL, NULL, NULL, 0, 0, '4', '3204285907170002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (943, '000943', NULL, 'SHIN AMADIS APRILIANTO', NULL, 'KOMP.BUMI ASRI III JL.VILLA ASRI TENGAHV-C.26 RT 002 RW 010 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2008-04-07', NULL, NULL, NULL, 0, 0, '4', '3273140704080003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (944, '000944', NULL, 'LELYWATI IDHAM', NULL, 'JL.KANAYAKAN BLK D-27 RT 002 RW 008 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1947-11-07', NULL, NULL, NULL, 0, 0, '4', '3273024711470001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (945, '000945', NULL, 'DEDE RUSTAMAN', NULL, 'KP. CIKAWUNG RT 3 RW 11 MEKARJAYA CIKALONGWETAN BANDUNG BARAT JAWA BARAT', '1979-06-23', NULL, NULL, NULL, 0, 0, '4', '3217042306790001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (946, '000946', NULL, 'FAKHRUL RAZI', NULL, 'UNISBA RAYA NO.141 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1970-06-13', NULL, NULL, NULL, 0, 0, '4', '3204061306700001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (947, '000947', NULL, 'SYALEISHA YASMINE RAZI', NULL, 'UNISBA RAYA NO.141 RT 004 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2004-05-15', NULL, NULL, NULL, 0, 0, '4', '3204065505040007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (948, '000948', NULL, 'SITI NURSANTIKA', NULL, 'BABAKAN 30 A RT 2 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1994-04-27', NULL, NULL, NULL, 0, 0, '4', '3204066704940002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (949, '000949', NULL, 'IDA WIDANINGSIH', NULL, 'JL. DR. JUNJUNAN NO. 70 RT 006 RW 010 SUKABUNGAH SUKAJADI KOTA BANDUNG JAWA BARAT', '1961-01-17', NULL, NULL, NULL, 0, 0, '4', '3273075710610002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (950, '000950', NULL, 'SUWENDAR', NULL, 'GG.AKUR NO.11 RT 3 RW 9 CIHAUR GEULIS CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1972-03-12', NULL, NULL, NULL, 0, 0, '4', '3273181203720005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (951, '000951', NULL, 'BETTY AYU KURNIAWATI', NULL, 'JL.ACEH NO.12 RT 7 RW 7 BABAKAN CIAMIS SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '1970-08-23', NULL, NULL, NULL, 0, 0, '4', '3273196308700001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (952, '000952', NULL, 'LILIM HALIMAH, BH.SC, MHS PY.', NULL, 'KOMP. GBA- III BLOK A-1 NO.18 RT 6 RW 10 CIPAGALO BOJONGSOANG BANDUNG JAWA BARAT', '1970-09-06', NULL, NULL, NULL, 0, 0, '4', '3204084609700008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (953, '000953', NULL, 'SOKLARI', NULL, 'JATIHANDAP RT 007 RW 009 JATIHANDAP MANDALAJATI KOTA BANDUNG JAWA BARAT', '1970-09-07', NULL, NULL, NULL, 0, 0, '4', '3273300709700007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (954, '000954', NULL, 'RADEN ADJI MUHAMMAD AGUNG', NULL, 'JL. SUKAMANTRI II NO. 153/144D RT 2 RW 2 SUKALUYU CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1982-10-17', NULL, NULL, NULL, 0, 0, '4', '3273231710820001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (955, '000955', NULL, 'SURYATI', NULL, 'LEBAK SIUH RT 005 RW 001 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1972-05-24', NULL, NULL, NULL, 0, 0, '4', '3204066405720001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (956, '000956', NULL, 'ARBAIYAH SATRIANI', NULL, 'JL.SAMOJA DALAM NO.74/121 RT 7 RW 8 SAMOJA BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1973-01-25', NULL, NULL, NULL, 0, 0, '4', '3273126501730003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (957, '000957', NULL, 'ANDHITA NURUL KHASANAH', NULL, 'JL.SULAKSANA BARU I NO.10 RT 6 RW 7 CICAHEUM KIARACONDONG KOTA BANDUNG JAWA BARAT', '1988-08-08', NULL, NULL, NULL, 0, 0, '4', '3273164808880005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (958, '000958', NULL, 'MUHAMAD RIZKY ADITYA AF', NULL, 'JL. MAMAYUDA NO. 11 RT 3 RW 8 DAYEUHKOLOT DAYEUHKOLOT BANDUNG JAWA BARAT', '1999-08-11', NULL, NULL, NULL, 0, 0, '4', '3204121108990001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (959, '000959', NULL, 'DJEDJE', NULL, 'JL. UNISBA X NO.242 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1973-07-27', NULL, NULL, NULL, 0, 0, '4', '3204062707730002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (960, '000960', NULL, 'EVA NURSEHA', NULL, 'KOMP GBA 1 BLOK E NO. 111 RT 6 RW 14 BOJONGSOANG BOJONGSOANG BANDUNG JAWA BARAT', '1990-06-25', NULL, NULL, NULL, 0, 0, '4', '3204086506900002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (961, '000961', NULL, 'HILWATI HINDERSAH', NULL, 'JL.DIPATI UKUR NO.61 RT 3 RW 10 LEBAK GEDE COBLONG KOTA BANDUNG JAWA BARAT', '1958-05-16', NULL, NULL, NULL, 0, 0, '4', '3273025605580005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (962, '000962', NULL, 'EFIK YUSDIANSYAH', NULL, 'JL.TANJUNGSARI ASRI 2 NO.9 RT 2 RW 6 ANTAPANI WETAN ANTAPANI KOTA BANDUNG JAWA BARAT', '1969-12-04', NULL, NULL, NULL, 0, 0, '4', '3204080412690009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (963, '000963', NULL, 'AHMAD ARIF NURRAHMAN', NULL, 'PERUMAHAN TAMAN MADINA JL.PERMATA INTEN RT 7 RW 11 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '1985-08-08', NULL, NULL, NULL, 0, 0, '4', '3306060808850001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (964, '000964', NULL, 'AMRULLAH HAYATUDIN', NULL, 'KOMPLEK TAMAN BUNGA CILAME G-2 NO.1 RT 11 RW 23 CILAME NGAMPRAH BANDUNG BARAT JAWA BARAT', '1982-01-04', NULL, NULL, NULL, 0, 0, '4', '3217060401820009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (965, '000965', NULL, 'HEDI SETIAWAN', NULL, 'JL. UNISBA I NO.17 RT 001 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1967-05-08', NULL, NULL, NULL, 0, 0, '4', '3204060805670001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (966, '000966', NULL, 'BILL IZZY NUGRAHA', NULL, 'JL.SAMOJA DALAM NO.74/121 RT 007 RW 008 SAMOJA BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '2015-07-13', NULL, NULL, NULL, 0, 0, '4', '3273121307150002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (967, '000967', NULL, 'RYAN DWI FITRIANSYAH', NULL, 'KP. LEGOK RINGGIT  RT 1 RW 13 PADAULUN MAJALAYA BANDUNG JAWA BARAT', '2000-01-08', NULL, NULL, NULL, 0, 0, '4', '3204140801000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (968, '000968', NULL, 'YASMIN PUTRI DERIN TSA', NULL, 'JL.PAGARSIH GG.PA OYON NO.8 RT 006 RW 006 JAMIKA BOJONGLOA KALER KOTA BANDUNG JAWA BARAT', '2000-07-21', NULL, NULL, NULL, 0, 0, '4', '3273176107000006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (969, '000969', NULL, 'MUHAMMAD ALFANSA RINALDI', NULL, 'BANGKA BARAT', '2001-02-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (970, '000970', NULL, 'REZA ARDILA FITRI', NULL, NULL, '2002-10-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (971, '000971', NULL, 'MOCHAMAD AKBAR GILANG S', NULL, NULL, '2003-05-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (972, '000972', NULL, 'JASMINE PUSPA A', NULL, NULL, '2003-07-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (973, '000973', NULL, 'VIONA NATHASYA GUNAWAN', NULL, NULL, '2000-12-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (974, '000974', NULL, 'RIYADH ATHIF SYAUQI', NULL, NULL, '2003-10-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (975, '000975', NULL, 'RYAN PEBRYANSYAH', NULL, 'JL.KEBON BIBIT RT 004 RW 004 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2000-02-18', NULL, NULL, NULL, 0, 0, '4', '3273091802000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (976, '000976', NULL, 'SAMIRA MOCHAMAD BUFAGH', NULL, 'JL CENDANA I/17 RT 012 RW 003 SINGONEGARAN PESANTREN KOTA KEDIRI JAWA TIMUR', '1981-08-24', NULL, NULL, NULL, 0, 0, '4', '3571036408810003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (977, '000977', NULL, 'AZHAR SALMA', NULL, NULL, '2003-01-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (978, '000978', NULL, 'EKA SUGIANTO', NULL, 'JL.KEBON JAYANTI NO.109/134-A RT 4 RW 11 KEBON JAYANTI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1991-11-09', NULL, NULL, NULL, 0, 0, '4', '3273020911910010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (979, '000979', NULL, 'DINA NABILA', NULL, 'KP. JAMBUDIPA NO. 05 RT 07 RW 02', '2001-03-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (980, '000980', NULL, 'ANDELITA PUTRI', NULL, NULL, '2001-05-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (981, '000981', NULL, 'VINKA KHAERUNNISA ALIFA', NULL, 'PINUS REGENCY CLUSTER GARDEN VILLAS II', '2001-03-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (982, '000982', NULL, 'CHEARRA AJENG ANDRIANI', NULL, 'JL. PENGHULU RT 06 RW 03 DESA SIJUK', '2004-10-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (983, '000983', NULL, 'NANDA THALIA', NULL, NULL, '1999-09-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (984, '000984', NULL, 'INTAN RAHMAWATI', NULL, 'KP. PADASONO RT 005 RW 002 PADASUKA CIKAJANG GARUT JAWA BARAT', '2001-10-10', NULL, NULL, NULL, 0, 0, '4', '3205224107010030', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (985, '000985', NULL, 'NOVIE FRANSISCA IRWANTO', NULL, 'JL.  CCI  RAYA  NO.  13 RT 001 RW 015 MEKARRAHAYU MARGAASIH BANDUNG JAWA BARAT', '1981-11-21', NULL, NULL, NULL, 0, 0, '4', '3204106111810004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (986, '000986', NULL, 'ANDALUSIA NENENG PERMATASARI', NULL, 'KOMP. BOJONG KONENG MAKMUR BARAT NO.21 RT 4 RW 11 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1986-01-29', NULL, NULL, NULL, 0, 0, '4', '3204076901860001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (987, '000987', NULL, 'KHILDA ISHMAH FAUZIYAH', NULL, 'KP. SUDIMAMPIR NO. 10 RT03 RW 07', '2003-05-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (988, '000988', NULL, 'AZZAM SYAEFUL ISLAM', NULL, 'JL. KOPO GG. H. PAK SAHDI NO. 24', '2004-04-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (989, '000989', NULL, 'ANA RUSNAYANTI', NULL, 'JL.SOFWAN HARIS NO.4 RT 004 RW 009 KEBON JERUK ANDIR KOTA BANDUNG JAWA BARAT', '1974-01-09', NULL, NULL, NULL, 0, 0, '4', '3273054901740006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (990, '000990', NULL, 'RIZKI MOCHAMMAD FAISAL', NULL, 'KP. MUTIARA RT 02 RW 06', '2000-05-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (991, '000991', NULL, 'AMIN BUDIANTO', NULL, 'RANCAEKEK PERMAI  NO. 21 RT 004 RW 018 RANCAEKEK WETAN RANCAEKEK BANDUNG JAWA BARAT', '1970-11-23', NULL, NULL, NULL, 0, 0, '4', '3204282311700002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (992, '000992', NULL, 'WIKI ANGGA WIKSANA', NULL, 'JL.CILENGKRANG I KOMP.ASTOM B-18 RT 3 RW 4 PALASARI CIBIRU KOTA BANDUNG JAWA BARAT', '1981-04-25', NULL, NULL, NULL, 0, 0, '4', '3204122504810003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (993, '000993', NULL, 'SILMI NIDIA S', NULL, NULL, '2004-06-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (994, '000994', NULL, 'GIANDIS SABIA ROLANDA', NULL, NULL, '2004-02-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (995, '000995', NULL, 'ERLISA IRAWATI PUTRI', NULL, 'PERUMAHAN TALANG SARI REGENCY BLOK J5 KOTA SAMARINDA', '2001-08-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (996, '000996', NULL, 'ANANTA', NULL, NULL, '2003-05-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (997, '000997', NULL, 'HENDRA SAPUTRA', NULL, NULL, '1989-10-05', NULL, NULL, NULL, 0, 0, '4', '3674031501900012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (998, '000998', NULL, 'ANGGI MEILIASARI', NULL, 'BATUMARTA XI BLOK C1 RT 03 RW 01 KABUPATEN OGAN KOMERING ULU', '2000-05-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (999, '000999', NULL, 'AKHMAD YUSUP', NULL, 'JL. PERMATA TAMANSARI ASRI 3 NO. 16 RT 10 RW 11 CISARANTEN KULON, ARCAMANIK KOTA BANDUNG', '1991-09-16', NULL, NULL, NULL, 0, 0, '4', '3328141609910002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1000, '001000', NULL, 'MAULANA YUSUF ZEIN', NULL, 'DUSUN KARANG ANYAR BARDI RT 05 RW 03', '2004-01-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1001, '001001', NULL, 'AHMAD BOY ZIKRI', NULL, 'JL.SEKELOA SELATAN NO.26 RT 005 RW 015 LEBAK GEDE COBLONG KOTA BANDUNG JAWA BARAT', '2003-01-15', NULL, NULL, NULL, 0, 0, '4', '3273021501030009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1002, '001002', NULL, 'YOGI FEBRIAN', NULL, NULL, '2003-02-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1003, '001003', NULL, 'NAURA HUMAIRA', NULL, NULL, '2001-08-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1004, '001004', NULL, 'HANIFAH RAHMAH', NULL, NULL, '2000-01-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1005, '001005', NULL, 'AISYAH SUHERMAN', NULL, 'JL. CILENTAH DLM III NO.33A RT 006 RW 008 BURANGRANG LENGKONG KOTA BANDUNG JAWA BARAT', '1992-12-20', NULL, NULL, NULL, 0, 0, '4', '3204256012920002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1006, '001006', NULL, 'MOHAMAD TEGAR', NULL, 'JL.BABAKAN CIAMIS NO.114/1-B RT 005 RW 007 BABAKAN CIAMIS SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '2003-07-10', NULL, NULL, NULL, 0, 0, '4', '3273195007030001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1007, '001007', NULL, 'MUHAMAD ADAFIAH', NULL, 'CLUSTER CARISSA BLOK K27 KABUPATEN TANGERANG', '1996-12-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1008, '001008', NULL, 'MUHAMMAD TRESNADI HIKMAT', NULL, 'JL.MANDALA IX NO.84 RT 2 RW 11 JATIHANDAP MANDALAJATI KOTA BANDUNG JAWA BARAT', '1974-03-14', NULL, NULL, NULL, 0, 0, '4', '3273301403740002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1009, '001009', NULL, 'AZKA DARA SYAHRANI', NULL, NULL, '2001-08-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1010, '001010', NULL, 'SENI BESTIA MARLA', NULL, 'JL.MA EJA CIKAMANDILAN RT 004 RW 003 CIBADUYUT BOJONGLOA KIDUL KOTA BANDUNG JAWA BARAT', '2001-07-10', NULL, NULL, NULL, 0, 0, '4', '3273175007010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1011, '001011', NULL, 'INDAH SETIAWATI', NULL, 'JL.JAJAWAY DAGO ATAS NO.37 RT 2 RW 1 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1990-04-19', NULL, NULL, NULL, 0, 0, '4', '3273195904900001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1012, '001012', NULL, 'NOFI BESTARI', NULL, 'LING. BABAKAN RT 03 RW 04 KEC. LANGENSARI KOTA BANJAR', '1998-08-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1013, '001013', NULL, 'ZAHRAHAN NURDIANSYAH', NULL, NULL, '2000-05-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1014, '001014', NULL, 'MILLAH AL HANIEFA QOMARUDDIN', NULL, 'PSP JL. ANGGREK III BLOK B.IV /NO.7 RT 4 RW 9 PASIR PUTIH SAWANGAN KOTA DEPOK JAWA BARAT', '1994-05-27', NULL, NULL, NULL, 0, 0, '4', '3204086705940004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1015, '001015', NULL, 'SYIFA', NULL, 'KP. CIPANDAK DESA JAYAPURA KEC. CIDAUN KABUPATEN CIANJUR', '1998-07-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1016, '001016', NULL, 'MUHAMMAD FATHAN ABDILLAH', NULL, 'JL.TAMAN HEWAN NO.7-B/56 RT 001 RW 008 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '2003-05-12', NULL, NULL, NULL, 0, 0, '4', '3273021205030011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1017, '001017', NULL, 'LELA NURSINAH', NULL, 'KP. LEBAK SIUH RT 005 RW 001 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1996-05-25', NULL, NULL, NULL, 0, 0, '4', '3204066505960004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1018, '001018', NULL, 'KALEI KALEA KAVINDRA ZAHRA', NULL, 'JL.PACUAN KUDA NO.16 RT 002 RW 006 SUKAMISKIN ARCAMANIK KOTA BANDUNG JAWA BARAT', '2006-11-26', NULL, NULL, NULL, 0, 0, '4', '3273246611060009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1019, '001019', NULL, 'AMR ARDHY MAHALYN ASH-SHIDDIQ', NULL, 'KP. CIPARIUK RT 002 RW 027 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '2007-03-09', NULL, NULL, NULL, 0, 0, '4', '3204060903070005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1020, '001020', NULL, 'YURISTIA WIRA CHOLIFAH', NULL, 'JL  MERIAM NO.90 - SANGKURIANG RT 002 RW 020 CIPAGERAN CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1989-10-05', NULL, NULL, NULL, 0, 0, '4', '3209364510890001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1021, '001021', NULL, 'H DIELAR GRAHA PRATAMA', NULL, 'KP. PANYEBRANGAN RT 2 RW 1 GUNUNGSARI SUKANAGARA CIANJUR JAWA BARAT', '2003-05-25', NULL, NULL, NULL, 0, 0, '4', '3203192505030001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1022, '001022', NULL, 'ASLIA NUR AWALIA PUTRI', NULL, NULL, '2003-07-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1023, '001023', NULL, 'KANYAKA HAJJAR SAGHARA', NULL, 'PERUM GENTING PURI JL. WATAMPONE BLOK D2 NO. 10', '2002-09-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1024, '001024', NULL, 'SYAHRIR ZEIN RUMATUMIA', NULL, 'JL.PENDIDIKAN RT 0 RW 0 GESER SERAM TIMUR SERAM BAGIAN TIMUR MALUKU', '2000-02-24', NULL, NULL, NULL, 0, 0, '4', '8105022402000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1025, '001025', NULL, 'MUHAMMAD FIRMAN SHIDIQ', NULL, NULL, '2004-06-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1026, '001026', NULL, 'RAFI GAVRILA N', NULL, NULL, '2003-10-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1027, '001027', NULL, 'SULTAN FAHRY ALFAUZI RIDWAN', NULL, 'KP. BOJONG KOPO RT 001 RW 001 LOJI SIMPENAN SUKABUMI JAWA BARAT', '2001-04-19', NULL, NULL, NULL, 0, 0, '4', '3202021904010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1028, '001028', NULL, 'SALMA NADA SALSABILA', NULL, NULL, '2004-06-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1029, '001029', NULL, 'TRISKA R', NULL, NULL, '2001-12-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1030, '001030', NULL, 'AJENG ANGGRAENI', NULL, 'KP. PATENGGENG RT 07 RW 02 ARJASARI', '2001-08-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1031, '001031', NULL, 'WINAR KURNIAWATI', NULL, 'WISMA  BAKTI  NO  16 KOMP ANEKA BAKTI', '1995-12-23', NULL, NULL, NULL, 0, 0, '4', '3277016312950017', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1032, '001032', NULL, 'TIA SITI ROILA', NULL, 'JL. DURACMAN KELURAHAN TUGUSARI KAB. LAMPUNG BARAT', '1999-09-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1033, '001033', NULL, 'GINA GIPTIA HUMANISA BAHRI', NULL, 'BUMI PANYILEUKAN M.3 NO.6 RT 5 RW 11 CIPADUNG KIDUL PANYILEUKAN KOTA BANDUNG JAWA BARAT', '2002-06-15', NULL, NULL, NULL, 0, 0, '4', '3273285506020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1034, '001034', NULL, 'GITA CANTIKA TRI JUANITA', NULL, 'JL.TAMANSARI ATAS NO.59/59 RT 2 RW 14 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2004-09-23', NULL, NULL, NULL, 0, 0, '4', '3273096309040003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1035, '001035', NULL, 'IRENA PARAMITA PRAMONO', NULL, 'SOBRAH RT 6 RW 2 GUNTING WONOSARI KLATEN JAWA TENGAH', '1987-12-17', NULL, NULL, NULL, 0, 0, '4', '3310135712870002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1036, '001036', NULL, 'H.ARIFIN SYATIBI LC', NULL, 'JL.PACUL IV NO.11 RT 7 RW 11 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1954-09-09', NULL, NULL, NULL, 0, 0, '4', '3273160909540001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1037, '001037', NULL, 'ZAHRA AINAYAH HAFIDZ', NULL, 'JL. OTISTA 3 NO. 4 PAMOYANAN CIANJUR KABUPATEN CIANJUR', '2000-12-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1038, '001038', NULL, 'ILMA RIZKYA RAMADHANI', NULL, 'JL. BABAKAN SURABAYA GG. DESANO. 21 RT 09 RW 03', '2001-12-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1039, '001039', NULL, 'AMELDA OKTAPIA', NULL, 'JL. SUKAWARNA BARU BLOK F NO. 13', '2002-10-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1040, '001040', NULL, 'DELINA MUTIARA', NULL, 'KP. SUKASARI RT 01 RW 11', '2001-11-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1041, '001041', NULL, 'MUNNA MUZZIAH', NULL, 'KP. NYALINDUNG RT 18 RW 4', '2004-05-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1042, '001042', NULL, 'MUHAMMAD RIZAL SYAWAL', NULL, 'GOSOMA RT 4 RW 3 GOSOMA TOBELO HALMAHERA UTARA MALUKU UTARA', '1996-12-20', NULL, NULL, NULL, 0, 0, '4', '8203052012960002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1043, '001043', NULL, 'ELVINA ISTIAZAH MAHESWARI', NULL, 'PERUMAHAN JASMINE VILLAGE BLOK C NO. 26', '2004-01-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1044, '001044', NULL, 'NENENG NURAINI ROHMAH', NULL, 'KP SIRAH RANCA 04/09', '1995-12-14', NULL, NULL, NULL, 0, 0, '4', '3204135412950005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1045, '001045', NULL, 'WAHYU YUHANA', NULL, 'JL.TAMAN SARI NO.55/56 RT 2 RW 5 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '1964-12-09', NULL, NULL, NULL, 0, 0, '4', '3273020912640006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1046, '001046', NULL, 'DEVI HERLINA', NULL, 'JL. DEWI SARTIKA NO. 16 RT 003 RW 001 CICALENGKA KULON CICALENGKA BANDUNG JAWA BARAT', '1969-07-27', NULL, NULL, NULL, 0, 0, '4', '3204256707690006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1047, '001047', NULL, 'NABILA ALYA FAKHIRAH', NULL, 'JL. DESA X NO. 102', '2001-03-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1048, '001048', NULL, 'AFRIYANI', NULL, 'BATAM', '2002-01-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1049, '001049', NULL, 'TARRA TIFFANY', NULL, 'KOMP GRIYA BANDUNG ASRI 1 BLOK G NO. 68 RT 2 RW 15 BOJONGSOANG BOJONGSOANG BANDUNG JAWA BARAT', '2002-04-08', NULL, NULL, NULL, 0, 0, '4', '1708044804020003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1050, '001050', NULL, 'ABDULLAH ABDUL ROHMAN', NULL, 'JORONG KOTA, LABUAH, LIMA KAUM KABUPATEN TANAH DATAR', '1997-10-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1051, '001051', NULL, 'MUHAMMAD SODIK SOLAHUDIN', NULL, 'KP. PALAYANGAN RT 01 RW 04 DESA SINDANGSARI', '2002-06-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1052, '001052', NULL, 'MIRA SANTIKA', NULL, 'KP. LEGOK KONDANG RT 03 RW 09 KABUPATEN BANDUNG', '2000-06-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1053, '001053', NULL, 'ANDINI PUTRI UTAMI', NULL, 'PERUM EKAMAS PERMAI BLOK BF.3 NO.10 RT 4 RW 5 PANGULAH UTARA KOTA BARU KARAWANG JAWA BARAT', '2001-10-26', NULL, NULL, NULL, 0, 0, '4', '3215256610010003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1054, '001054', NULL, 'RIDHA MERLIAN NURAZIZAH', NULL, 'PERUM PURNAWIRA ASRI RT 004 RW 005 CIPANENGAH LEMBURSITU KOTA SUKABUMI JAWA BARAT', '2002-03-08', NULL, NULL, NULL, 0, 0, '4', '3272065803020900', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1055, '001055', NULL, 'TARISA PEROLIN', NULL, 'KP. CIPATAT BINONG RT 003 RW 012 LAGADAR MARGAASIH BANDUNG JAWA BARAT', '2002-06-16', NULL, NULL, NULL, 0, 0, '4', '3204105606020005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1056, '001056', NULL, 'AISYAH RANIDA RAHMAWATI', NULL, 'KOMPLEKS IRMANJAYA CENDRAWASIH V RT 1 RW 5 AMBAN MANOKWARI BARAT MANOKWARI PAPUA BARAT', '2004-03-09', NULL, NULL, NULL, 0, 0, '4', '9202014903040004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1057, '001057', NULL, 'ADHIKA AFRIADI', NULL, 'KP. SADIK RT 014 RW 004 KEL. PAGERAGUNG', '2001-04-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1058, '001058', NULL, 'HANIFAN MUSLIMAN', NULL, 'KP. BALANDONGAN DESA SINDANGLAYA GARUT', '2000-03-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1059, '001059', NULL, 'NISRINA FAWWAZY TAORIK', NULL, 'KP. KEBONRANDU RT 003 RW 022 CIBADAK CIBADAK SUKABUMI JAWA BARAT', '2003-01-03', NULL, NULL, NULL, 0, 0, '4', '3202114301030004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1060, '001060', NULL, 'MUHAMMAD RAFI PRAYATA RAHAYU', NULL, 'JL.MARS TIMUR VI NO.01 RT 006 RW 007 MANJAHLEGA RANCASARI KOTA BANDUNG JAWA BARAT', '2005-05-02', NULL, NULL, NULL, 0, 0, '4', '3273230205030002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1061, '001061', NULL, 'HAIKAL NUGRAHA', NULL, 'JL.PASIRLAYUNG UTARA NO.A-11 RT 001 RW 002 PASIRLAYUNG CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2002-12-08', NULL, NULL, NULL, 0, 0, '4', '3273140812020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1062, '001062', NULL, 'CITRA BRITNEY', NULL, 'INDRAMAYU DESA TELUK AGUNG', '2003-07-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1063, '001063', NULL, 'FIDA SURTINIYATI SHOFIA', NULL, 'KP. BUAHPIIT RT 002 RW 002 WARJABAKTI CIMAUNG BANDUNG JAWA BARAT', '2000-12-04', NULL, NULL, NULL, 0, 0, '4', '3204174412000002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1064, '001064', NULL, 'INKA AULIA MUTIARA', NULL, 'BABAKAN CIANJUR RT 003 RW 007 CAMPAKA ANDIR KOTA BANDUNG JAWA BARAT', '2001-06-14', NULL, NULL, NULL, 0, 0, '4', '3273055406010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1065, '001065', NULL, 'M YASNI ISHAK', NULL, NULL, '2003-07-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1066, '001066', NULL, 'TASYA ASPIRANTI', NULL, 'KOMP. UNISBA JL. UNISBA RAYA NO.96 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1970-03-16', NULL, NULL, NULL, 0, 0, '4', '3204065603700007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1067, '001067', NULL, 'FRAHARI PERDANA PUTRA', NULL, 'JL. UNISBA XIII NO.205 MANDALA MEKAR RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2001-12-08', NULL, NULL, NULL, 0, 0, '4', '3204060812010012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1068, '001068', NULL, 'NATASHA FITRI', NULL, NULL, '2002-07-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1069, '001069', NULL, 'RISWANTO', NULL, NULL, '1991-03-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1070, '001070', NULL, 'HERDI LIANA NUGRAHA', NULL, 'KP CINERANG RT 2 RW 9 SUKAMULYA NARINGGUL CIANJUR JAWA BARAT', '1998-03-11', NULL, NULL, NULL, 0, 0, '4', '3203241103980006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1071, '001071', NULL, 'SILVIA PUTRI DAMAYANTI', NULL, 'JL. PANCURAN MAS NO. 51 RT 11 RW 03 BLOK DESA', '2002-07-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1072, '001072', NULL, 'MUHAMMAD KENZIE RAFIF AL GHANI', NULL, 'JL.PELESIRAN NO.103/56 RT 002 RW 006 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '2009-05-02', NULL, NULL, NULL, 0, 0, '4', '3277010205090005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1073, '001073', NULL, 'YANI CAHYANI', NULL, 'KP. CAMPAKA RT 2 RW 1 DEPOK CISOMPET GARUT JAWA BARAT', '1992-07-20', NULL, NULL, NULL, 0, 0, '4', '3205286007920001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1074, '001074', NULL, 'DEDE MUSLIH', NULL, 'KOMP. PERMATA BIRU BLOK AS NO. 35 RT 008 RW 023 CINUNUK CILEUNYI BANDUNG JAWA BARAT', '1973-07-26', NULL, NULL, NULL, 0, 0, '4', '3204052607730002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1075, '001075', NULL, 'SARAH GUNAWAN', NULL, NULL, '2002-09-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1076, '001076', NULL, 'FAZIRA AGUSTINA', NULL, 'JL. MELATI PASAR BAWAH PROVINSI JAMBI', '2002-08-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1077, '001077', NULL, 'WINDA FADILAH JULIANA DEWI', NULL, 'KP. KERANGKANG RT 03 RW 02 DESA BUNIBAKTI', '2003-07-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1078, '001078', NULL, 'JULIANTI', NULL, 'DUSUN TELAGA RT null RW null PIRU SERAM BARAT SERAM BAGIAN BARAT MALUKU', '2001-10-29', NULL, NULL, NULL, 0, 0, '4', '8106026910010003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1079, '001079', NULL, 'HANA DHIA SALSABILA', NULL, 'JL. CIMUNCANG DALAM NO. 29 RT 02 RW 06', '2001-08-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1080, '001080', NULL, 'MUHAMMAD RAFLI AKBAR', NULL, 'BEKASI', '2001-03-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1081, '001081', NULL, 'ETIKANIA', NULL, 'PURI CIPAGERAN INDAH 1 BLOK D NO. 150', '2003-07-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1082, '001082', NULL, 'KHOERUNNISA PRIHATINI', NULL, 'DUSUN MULYASARI RT 12 RW 03 DESA PURWASARI', '2003-03-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1083, '001083', NULL, 'ZAHRA AULIA HABIBAH', NULL, 'PERUMAHAN TAMAN RAYA BEKASI BLOK F2/27 RT 08 RW 21', '2002-10-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1084, '001084', NULL, 'SITI AYU NURHOLISHAH', NULL, 'KP. RAGAS GRENYANG KECAMATAN PULO AMPEL', '2002-02-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1085, '001085', NULL, 'SALMAN AL-FARIZI', NULL, 'KP. KAMARUNG SELATAN RT 39 RW 10', '2002-04-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1086, '001086', NULL, 'MUTIARA FADILAH', NULL, NULL, '2002-04-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1087, '001087', NULL, 'NAURA SYAHIRA FIRMAYUNI', NULL, 'JL. SETIA GRAHA III NO. 31 MARGASARI', '2002-06-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1088, '001088', NULL, 'SANIA NURHAKIKI', NULL, NULL, '2002-02-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1089, '001089', NULL, 'RATU TASYA ALIESKA', NULL, 'JL. JENDRAL AHMAD YANI NO. 127 RT 12 RW 04 DESA CIPAISAN', '2001-01-08', NULL, NULL, NULL, 0, 0, '4', '3214014801010010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1090, '001090', NULL, 'HIRAWATI OEMAR', NULL, 'JL.BANGUNAN BARAT NO.11 RT 1 RW 4 KAYU PUTIH PULOGADUNG KOTA ADM. JAKARTA TIMUR DKI JAKARTA', '1968-07-15', NULL, NULL, NULL, 0, 0, '4', '3175025507680009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1091, '001091', NULL, 'SINTA DEWI PATMAWATI', NULL, 'JL. UNISBA X NO.242 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2001-01-11', NULL, NULL, NULL, 0, 0, '4', '3204065101010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1092, '001092', NULL, 'DESI WATI PRATIWI', NULL, 'JL. UNISBA X NO.242 RT 004 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1997-02-26', NULL, NULL, NULL, 0, 0, '4', '3204066602970002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1093, '001093', NULL, 'BIYAN FARIKH PALGUNADI', NULL, 'KOMPLEK UNISBA NO. 231 JL. UNISBA RAYA RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2011-05-31', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1094, '001094', NULL, 'ANDARA NAJLA JILAN', NULL, 'KOMPLEK UNISBA NO. 231 JL. UNISBA RAYA RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1996-08-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1095, '001095', NULL, 'RISMA NURHAYATI', NULL, 'JL. HAUR PANCUH II NO. 17B RT 02 RW 04 BANDUNG', '1997-01-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1096, '001096', NULL, 'ATHALLAH FARHAN THALIB RABBANI', NULL, 'PERUMAHAM UNISBA JL. UNISBA I NO.16 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2000-11-04', NULL, NULL, NULL, 0, 0, '4', '3204060411000004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1097, '001097', NULL, 'TUTI SUMIATININGSIH', NULL, 'JL.SUKAMANTRI I NO.82/144D RT 004 RW 010 SUKALUYU CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1976-11-12', NULL, NULL, NULL, 0, 0, '4', '3273185211760002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1098, '001098', NULL, 'RIDWAN MESYA', NULL, 'JL.ANYER DALAM NO.14 RT 4 RW 4 KEBON WARU BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1990-05-07', NULL, NULL, NULL, 0, 0, '4', '3273120705900006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1099, '001099', NULL, 'INDRI PUSPITASARI', NULL, 'GG.NANGKASUNI NO.25/24-A RT 003 RW 018 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1994-02-18', NULL, NULL, NULL, 0, 0, '4', '3217015802940006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1100, '001100', NULL, 'NABILA AMALIA', NULL, 'DUSUN PARIGI RT 03 RW 03 KEC. PARIGI KABUPATEN PANGANDARAN', '2000-07-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1101, '001101', NULL, 'LATHANSYA MULYA', NULL, 'PURI TELUK JAMBE BLOK A7 NO. 24 KABUPATEN KARAWANG', '2001-02-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1102, '001102', NULL, 'YINYIN ZUYYINA LESTARI', NULL, 'KP. PAGENGGANG RT 20 RW 02 KABUPATEN LEBAK', '2000-05-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1103, '001103', NULL, 'VIVIE SULISTIAWATI', NULL, 'KP. TIRTARAYA DESA BUNGURSARI RT 03 RW 02 KABUPAYEN PURWAKARTA', '1998-11-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1104, '001104', NULL, 'PUTRI AULIA SUSILO', NULL, 'JL.KUBANG SARI VII NO. 54 RT 3 RW 6 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2003-08-12', NULL, NULL, NULL, 0, 0, '4', '3273025208030008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1105, '001105', NULL, 'NUR TUTI KHUSNUL KHOTIMAH', NULL, 'GG.RA.BARNAS II RT 1 RW 6 DUNGUS CARIANG ANDIR KOTA BANDUNG JAWA BARAT', '1995-04-06', NULL, NULL, NULL, 0, 0, '4', '3273054604950002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1106, '001106', NULL, 'PUTRI NUR MUTHMAINAH', NULL, 'SUKABAKTI RT 4 RW 7 SUKAPURA KIARACONDONG KOTA BANDUNG JAWA BARAT', '2002-04-19', NULL, NULL, NULL, 0, 0, '4', '3273165904020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1107, '001107', NULL, 'TRI AMBARWATI', NULL, NULL, '2000-06-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1108, '001108', NULL, 'RESTI APRIYANI WIJAYA', NULL, 'JL.AWI BITUNG NO.44 RT 001 RW 007 CICADAS CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '2007-04-07', NULL, NULL, NULL, 0, 0, '4', '3273144704070003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1109, '001109', NULL, 'AFWA AZKURY KUSUMAH', NULL, 'BTN KOTA BARU C4/30 RT 03 RW 12 KABUPATEN CIANJUR', '2001-02-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1110, '001110', NULL, 'MUHAMMAD ROFIQ HARIRI', NULL, 'KP. BOJONG HAUR RT 01 RW 01 DESA NEGLASARI KECAMATAN LENGKONG SUKABUMI', '2002-03-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1111, '001111', NULL, 'MUHAMMAD RAMDAN SIROJUDIN', NULL, 'KP. PULO RT 01 RW 05 DESA TANJUNG KAMUNING', '2002-11-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1112, '001112', NULL, 'ARYANTI', NULL, 'JL.IR.H.JUANDA RT 003 RW 007 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1966-04-25', NULL, NULL, NULL, 0, 0, '4', '3273026504660010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1113, '001113', NULL, 'IQBALUDIN', NULL, 'JL.H.BASAR NO.56-A RT 9 RW 5 KEBON JERUK ANDIR KOTA BANDUNG JAWA BARAT', '1995-05-10', NULL, NULL, NULL, 0, 0, '4', '3273051005950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1114, '001114', NULL, 'SALSABILA SHALFA AZ-ZAHRA', NULL, 'GRIYA KONDANG ASRI BLOK 1/17 RT 19 RW 07', '2003-05-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1115, '001115', NULL, 'ARINI', NULL, 'JL.TERBANG LAYANG 41 RT 004 RW 002 CISARANTEN ENDAH ARCAMANIK KOTA BANDUNG JAWA BARAT', '1961-07-06', NULL, NULL, NULL, 0, 0, '4', '3273244607610001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1116, '001116', NULL, 'LINDA PULUNGAN', NULL, 'PERUM UNISBA T 36 NO. 119 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1966-11-24', NULL, NULL, NULL, 0, 0, '4', '3204066411660006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1117, '001117', NULL, 'MUHAMMAD IQBAL SANTOSA', NULL, 'JL. BRATAYUDA BLOK 166 KP. SUKADANA KABUPATEN GARUT', '2002-08-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1118, '001118', NULL, 'WULAN', NULL, 'DUSUN SINDANGSUKA RT 02 RW 06 KABUPATEN CIAMIS', '1999-05-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1119, '001119', NULL, 'FIDINI KAMILAH ANDARA', NULL, 'KOMP.ANTHORIUM JL.GELOMBANG CINTA NO.8 RT 004 RW 004 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '2017-04-11', NULL, NULL, NULL, 0, 0, '4', '3273245104170002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1120, '001120', NULL, 'KAYLA ASKADINA SAHLA', NULL, 'KOMP.ANTHORIUM JL.GELOMBANG CINTA NO.8 RT 004 RW 004 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '2022-05-28', NULL, NULL, NULL, 0, 0, '4', '3273241411110011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1121, '001121', NULL, 'MIMIN MAEMUNAH', NULL, 'KOMPLEK UNISBA JL. UNISBA NO. 5 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1965-10-22', NULL, NULL, NULL, 0, 0, '4', '3204066210650003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1122, '001122', NULL, 'ADINDA RISKA RACHMAWATI', NULL, 'KP. POJOK DESA CIKAHURIPAN RT 06 RW 05 KABUPATEN BANDUNG', '2000-10-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1123, '001123', NULL, 'MESTIYA GUSJULIASIH', NULL, 'JL. BANJARNEGARA NO. 23 RT 05 RW 11 ANTAPANI', '2001-07-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1124, '001124', NULL, 'TIARA AYU LESTARI', NULL, 'KP. WARUNG CINA RT 01 RW 02', '2001-07-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1125, '001125', NULL, 'RESTI HILYATUN NASIPAH', NULL, 'RANCAUCIT DESA RANCAPANGGUNG KABUPATEN BANDUNG', '2000-08-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1126, '001126', NULL, 'IRA ELINA LISMANA', NULL, 'KP. SIRNARESMI RT 03 RW 25', '2000-10-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1127, '001127', NULL, 'RIZKI MULYANA', NULL, 'JL. MAKAM CARINGIN GANG MASJID SYAMDASIYAH', '2001-04-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1128, '001128', NULL, 'RICKY ISKANDAR', NULL, 'JL.BALONGGEDE NO.73 RT 009 RW 005 BALONG GEDE REGOL KOTA BANDUNG JAWA BARAT', '1969-07-14', NULL, NULL, NULL, 0, 0, '4', '3273111407690002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1129, '001129', NULL, 'SHALSHABILLAH ANANDA', NULL, 'KP. CIBOGO RT 20 RW 05 DESA CIBOGO', '2002-06-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1130, '001130', NULL, 'FIDYA ALFAFA AZIZ', NULL, 'LIANG JULANG RT 03 RW 01 KECAMATAN KADIPATEN', '2003-11-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1131, '001131', NULL, 'ANNISA APRODHITA JASMINE', NULL, 'JL. SERSAN BAJURI NO. 98 KECAMATAN ISOLA', '2002-02-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1132, '001132', NULL, 'IVA VIDYA KUSUMAWATI', NULL, 'JL.CISITU INDAH NO.1 RT 8 RW 12 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1982-09-14', NULL, NULL, NULL, 0, 0, '4', '3273085409820001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1133, '001133', NULL, 'RENGGANIS KAMANIKA', NULL, 'JL. JAGO NO. 16', '2019-05-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1134, '001134', NULL, 'AISYAH NAJMA', NULL, 'KAWALUYAAN', '2004-04-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1135, '001135', NULL, 'ARYO PRIAMBODHO', NULL, 'JL.MUARARAJEUN BARU NO.35 RT 1 RW 10 CIHAUR GEULIS CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1983-01-03', NULL, NULL, NULL, 0, 0, '4', '3273180301830001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1136, '001136', NULL, 'BUDI YUWONO', NULL, 'JL.TAMASARI BAWAH NO.95/59 RT 006 RW 020 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1965-05-16', NULL, NULL, NULL, 0, 0, '4', '3273091605650001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1137, '001137', NULL, 'MUHAMMAD ZAM ZAM', NULL, 'JL. BABAKAN CIAMIS NO.109 RT 3 RW 3 BABAKAN CIAMIS SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '1994-01-27', NULL, NULL, NULL, 0, 0, '4', '3273132701940002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1138, '001138', NULL, 'ELLY NURHAYATI', NULL, 'JL.CIHAMPELAS GG.MARGALAKSANA NO.84 RT 005 RW 009 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1959-05-16', NULL, NULL, NULL, 0, 0, '4', '3273095605590001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1139, '001139', NULL, 'PUTRI MARYAM', NULL, 'KP. KUTALUHUR DESA SUKARASA KABUPATEN BOGOR', '2000-02-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1140, '001140', NULL, 'ZALVA HIJATUL ARKANI', NULL, 'PERUM BUKIT GALIHPAKUWON BLOK.C4 NO.3 RT 003 RW 010 GALIHPAKUWON BL. LIMBANGAN GARUT JAWA BARAT', '2000-07-02', NULL, NULL, NULL, 0, 0, '4', '3205384207000002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1141, '001141', NULL, 'SITI RIZKI RIANIO', NULL, 'KP GIRI HARJA RT 2 RW 3 CINAGARA MALANGBONG GARUT JAWA BARAT', '1992-02-11', NULL, NULL, NULL, 0, 0, '4', '3205145102920006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1142, '001142', NULL, 'FIRZZA SHAFIRA RIZKIYANA', NULL, 'KP. PASIR LIMUS RT 07 RW 04', '2018-07-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1143, '001143', NULL, 'ALMA UKHTIANI NURHASAN', NULL, 'BLOK MINGGU` RT 3 RW 1 BANTARWARU LIGUNG MAJALENGKA JAWA BARAT', '2000-01-23', NULL, NULL, NULL, 0, 0, '4', '3210166301000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1144, '001144', NULL, 'LIA NURIYAENI', NULL, 'KP SEKEHONJE RT 2 RW 13 GIRIMEKAR CILENGKRANG BANDUNG JAWA BARAT', '1995-02-13', NULL, NULL, NULL, 0, 0, '4', '3207065302950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1145, '001145', NULL, 'ANDI NOPRIAWAN', NULL, 'JL.BUKIT DAGO UTARA II NO.27 RT 4 RW 3 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1992-11-26', NULL, NULL, NULL, 0, 0, '4', '3273022611920007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1146, '001146', NULL, 'NURANI FITRI KIREINA', NULL, 'JL.MULIA NO.1 RT 7 RW 8 PASTEUR SUKAJADI KOTA BANDUNG JAWA BARAT', '1990-02-14', NULL, NULL, NULL, 0, 0, '4', '3273075402900001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1147, '001147', NULL, 'INDAH YUANITA RAMON', NULL, 'JL. BUMI ASIH I BLOK D 5 RT 3 RW 4 CIPAMOKOLAN RANCASARI KOTA BANDUNG JAWA BARAT', '1987-06-13', NULL, NULL, NULL, 0, 0, '4', '3273235306870003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1148, '001148', NULL, 'DEKY ROSDIANA', NULL, 'KOMPLEK BUANA SOETA RESIDENCE A32', '1991-11-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1149, '001149', NULL, 'SHAKIRA FARADIBA R', NULL, 'JL. RAJAWALI SAKTI 2 NO. 32', '2015-12-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1150, '001150', NULL, 'FREEDZIA SALSABILA', NULL, 'LEUWIDAUN RT 2 RW 1 PAMINGGIR GARUT KOTA GARUT JAWA BARAT', '2003-07-02', NULL, NULL, NULL, 0, 0, '4', '3205014207030004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1151, '001151', NULL, 'ANISA SITI KURAESIN', NULL, 'JL.TAMANSARI BAWAH NO.56/59 RT 005 RW 020 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1994-04-28', NULL, NULL, NULL, 0, 0, '4', '3273116804940003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1152, '001152', NULL, 'ANISATUL AFIDAH', NULL, 'TAMANSARI BAWAH', '1995-09-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1153, '001153', NULL, 'LITTA PUSPITA DEWI', NULL, 'JL CISURIAN INDAH KP KANCAH RT 3 RW 15 CIHIDEUNG PARONGPONG BANDUNG BARAT JAWA BARAT', '1991-01-13', NULL, NULL, NULL, 0, 0, '4', '3217025301910001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1154, '001154', NULL, 'CITA ILMIANI DEWI', NULL, 'JL. PLUMERIA II NO.11 GRAND SHARON RESIDENCE RT 3 RW 11 CIPAMOKOLAN RANCASARI KOTA BANDUNG JAWA BARAT', '1985-12-21', NULL, NULL, NULL, 0, 0, '4', '3273236112850002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1155, '001155', NULL, 'FACHMY SUGIH PRADIFTA', NULL, 'JL. PLUMERIA II NO.11 GRAND SHARON RESIDENCE RT 3 RW 11 CIPAMOKOLAN RANCASARI KOTA BANDUNG JAWA BARAT', '1986-07-08', NULL, NULL, NULL, 0, 0, '4', '3273220807860006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1156, '001156', NULL, 'SINTA BELA  FEBRIANA', NULL, 'MEKARSARI, GARUT', '2001-02-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1157, '001157', NULL, 'RADEN FITRIA SISCANINGSIH', NULL, 'JL.CISAGA NO.8 RT 11 RW 7 SUKAMAJU CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1983-07-11', NULL, NULL, NULL, 0, 0, '4', '3273135107830003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1158, '001158', NULL, 'SYIFAA IZZA LATIFAH', NULL, 'KP. DUNGUS LEMBU GIRANG RT 002 RW 012 MARGAASIH MARGAASIH BANDUNG JAWA BARAT', '1999-02-11', NULL, NULL, NULL, 0, 0, '4', '3204105102990004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1159, '001159', NULL, 'TEDDY MULYAWAN ZULKARNAEN', NULL, 'JL.CIHAMPELAS NO.228 RT 005 RW 004 CIPAGANTI COBLONG KOTA BANDUNG JAWA BARAT', '1965-06-30', NULL, NULL, NULL, 0, 0, '4', '3273023006650009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1160, '001160', NULL, 'SARTINI', NULL, 'GG.PANCAMARGA NO.14 RT 003 RW 012 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1978-11-13', NULL, NULL, NULL, 0, 0, '4', '3273095311780001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1161, '001161', NULL, 'KURNIAWAN', NULL, 'PEMBANGUNAN.JLN.PANAWUAN RT 001 RW 008 SUKAJAYA TAROGONG KIDUL GARUT JAWA BARAT', '1978-04-25', NULL, NULL, NULL, 0, 0, '4', '3273102504780002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1162, '001162', NULL, 'SEPTIANI RAHMAWATI', NULL, 'JL. CISITU INDAH VI NO. 24', '1990-07-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1163, '001163', NULL, 'CECEP HAPIPUDIN', NULL, NULL, '2000-06-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1164, '001164', NULL, 'HAFIYA NARESWARI', NULL, 'JL. SETRAMURNI ATAS NO. 118', '2012-11-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1165, '001165', NULL, 'FERI DJUNAEDI', NULL, 'JL.TITIRAN DALAM I NO.17 RT 008 RW 005 SADANG SERANG COBLONG KOTA BANDUNG JAWA BARAT', '1976-11-26', NULL, NULL, NULL, 0, 0, '4', '3209392611760003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1166, '001166', NULL, 'REYNALD', NULL, NULL, '2014-12-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1167, '001167', NULL, 'REYFAN DZAKWAN ALTHAAF', NULL, 'JL.TAMAN SARI RT 005 RW 007 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '2014-11-17', NULL, NULL, NULL, 0, 0, '4', '3273021711140004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1168, '001168', NULL, 'WINNADYA HAFITRI RUSYADI', NULL, 'GG.MERDEKALIO II NO.67/24-B RT 2 RW 19 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1995-04-01', NULL, NULL, NULL, 0, 0, '4', '3273094104950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1169, '001169', NULL, 'FAQIH RADINA', NULL, 'JL.CIJEROKASO NO.69 F. RT 007 RW 001 SARIJADI SUKASARI KOTA BANDUNG JAWA BARAT', '1990-05-25', NULL, NULL, NULL, 0, 0, '4', '3273012505900003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1170, '001170', NULL, 'MUHAMMAD FATIH ARJUNA ALMAHDA', NULL, 'KP.KEBON TUJUH BAWAH RT 002 RW 004 CIUMBULEUIT CIDADAP KOTA BANDUNG JAWA BARAT', '2014-09-15', NULL, NULL, NULL, 0, 0, '4', '3273081509140002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1171, '001171', NULL, 'NADHIRA NURUL F', NULL, 'PERMATA BUAH BATU BLOK G NO. 7', '2003-01-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1172, '001172', NULL, 'ANNISYA RAUDHATUL', NULL, 'JL. BHAYANGKARA KOMPLEK SETUKPA POLRI BLOK G NO. 25', '2002-06-06', NULL, NULL, NULL, 0, 0, '4', '3272014606020021', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1173, '001173', NULL, 'SITI AINUN ROHANIAH', NULL, NULL, '2001-09-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1174, '001174', NULL, 'MUHAMMAD BAIHAWAFI', NULL, 'TAMAN MARCHELIA BLOK C88 BATAM CENTRE', '1999-09-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1175, '001175', NULL, 'RAFI MUHAMMAD SHIDIQ', NULL, NULL, '2002-02-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1176, '001176', NULL, 'GINA NUR FAUZIAH', NULL, NULL, '2003-06-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1177, '001177', NULL, 'AGNIA KARIMAH', NULL, NULL, '2001-02-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1178, '001178', NULL, 'LULU ALAWIYAH N', NULL, NULL, '2001-04-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1179, '001179', NULL, 'JIHAN HUWAIDA A', NULL, NULL, '2002-09-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1180, '001180', NULL, 'CANDRA KIRANA M', NULL, 'JL. PLTA SAGULING CIPONGKOR RT 02 RW 07', '2001-06-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1181, '001181', NULL, 'RAIHANNA MAULIDA A', NULL, 'JL. TAMANSARI GANG H. UNEN SUMANTRI', '2003-05-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1182, '001182', NULL, 'FAJAR INSAN FAUZAN', NULL, 'KP. BANCEUY RT 03 RW 08', '2000-03-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1183, '001183', NULL, 'FAUZIA FARIDA', NULL, 'JL. SEI SESAYAP RT 6 RW 0 KAMPUNG ENAM TARAKAN TIMUR KOTA TARAKAN KALIMANTAN UTARA', '1998-10-23', NULL, NULL, NULL, 0, 0, '4', '6473036310980004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1184, '001184', NULL, 'LA SYAFA ZIVNIMA NEVRY', NULL, 'KOMPLEK PEMDA BLOK D NO. 35 RT 05 RW 14', '2002-06-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1185, '001185', NULL, 'YUYUN APRILIA', NULL, 'JL TANUKILA NO. 4 B RT 1 RW 1 ANAIWOI KADIA KOTA KENDARI SULAWESI TENGGARA', '2002-04-03', NULL, NULL, NULL, 0, 0, '4', '7471084304020003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1186, '001186', NULL, 'RAHMAT LAURAME', NULL, 'DESA PUNGGALUKU RT 2 RW null PUNGGALUKU ABUKI KONAWE SULAWESI TENGGARA', '2002-11-10', NULL, NULL, NULL, 0, 0, '4', '7402101011020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1187, '001187', NULL, 'SANDRI LADY ARLEINDA', NULL, 'MEDAN', '2002-06-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1188, '001188', NULL, 'DAFFA YOANA KARVITO', NULL, 'JL. SURYA DHARMA BLOK CD NO. 13', '2002-03-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1189, '001189', NULL, 'SYAHDILA SINTA ADRISKIA', NULL, 'KP. CIKONENG RT 04 RW 08 KECAMATAN CIPARAY', '2002-09-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1190, '001190', NULL, 'INTAN YULIANA JUANDA', NULL, 'GUNUNG GILIK RT 03 RW 09 KARANGLOR WONOGIRI', '2002-07-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1191, '001191', NULL, 'UMI SOLEKHAH', NULL, 'JL.KIPUTIH DALAM NO.11 RT 4 RW 5 CIUMBULEUIT CIDADAP KOTA BANDUNG JAWA BARAT', '1997-07-14', NULL, NULL, NULL, 0, 0, '4', '3273085407970001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1192, '001192', NULL, 'AFFANDI. ISS', NULL, 'JL. UNISBA  RT 5 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1962-12-19', NULL, NULL, NULL, 0, 0, '4', '3204061912620001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1193, '001193', NULL, 'SUWANDA', NULL, 'JL. UNISBA NO. 113 RT 002 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1958-03-10', NULL, NULL, NULL, 0, 0, '4', '3204061003580003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1194, '001194', NULL, 'DITA AULIA PRAMESTI', NULL, 'DUSUN SALAM DARMA RT 05 RW 02 BUGIS TUA', '2003-05-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1195, '001195', NULL, 'ASRI LESTARI', NULL, 'KP. GOHA KIDUL RT 003 RW 004 TARUMAJAYA KERTASARI BANDUNG JAWA BARAT', '2004-03-04', NULL, NULL, NULL, 0, 0, '4', '3204315205000003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1196, '001196', NULL, 'ALIFIA NUR SHAFA', NULL, 'CIANJUR', '2001-07-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1197, '001197', NULL, 'ALIF FATHUR RAHMAN', NULL, 'KP. KUBANG BEUREUM BUAHBATU 81', '2003-09-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1198, '001198', NULL, 'ROBIANSAH', NULL, 'MUARA RAJEUN LAMA', '1999-05-31', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1199, '001199', NULL, 'DEA AURELIA', NULL, 'CIBALIGO RT 03 RW 16 CIMAHI', '2003-01-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1200, '001200', NULL, 'FITRIA NOERVITHA SHARI AMELIA', NULL, 'JL. CIPAERA SELATAN NO. 172/33 RT 03 RW 04', '2002-01-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1201, '001201', NULL, 'MALIHATUL AMALIYAH', NULL, NULL, '2001-06-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1202, '001202', NULL, 'UMAMAH RIZKY AMALIA', NULL, 'JL.S.SADDANG BARU NO.50A RT 1 RW 9 BALLA PARANG RAPPOCINI KOTA MAKASSAR SULAWESI SELATAN', '1999-11-02', NULL, NULL, NULL, 0, 0, '4', '7371134211990004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1203, '001203', NULL, 'SITI AYUNA', NULL, 'KP. CILEGUK RT 08 RW 04 CIENGANG GEGERBITUNG', '2004-09-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1204, '001204', NULL, 'DEVI NUR AZIZAH', NULL, 'DAGO, CISITU', '2001-04-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1205, '001205', NULL, 'DENITA SALSABILA', NULL, 'PERUM BUKIT PANORAMA BLOK B7 NO. 21', '2002-07-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1206, '001206', NULL, 'FARHAN HILAL', NULL, 'JL. AKASIA BLOK E37 NO. 3 RT 05 RW 13', '2002-11-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1207, '001207', NULL, 'SUMANTRI PERA BR SIREGAR', NULL, 'JL. PROYEK BARU NO. 87B RT 06 RW 06 PEKANBARU', '1991-02-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1208, '001208', NULL, 'MOCHAMAD AZHAR NUGRAHA', NULL, 'KP. CIPARAY RT 17 RW 05', '2002-02-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1209, '001209', NULL, 'NOVITA NAJWA ALFARIJI', NULL, 'INDO ALAM RESIDENCE D2/35', '2004-11-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1210, '001210', NULL, 'LESMANA PUTRA', NULL, 'JL.BABAKAN DESE RT 4 RW 6 KEBON WARU BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1994-05-12', NULL, NULL, NULL, 0, 0, '4', '3273121705940001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1211, '001211', NULL, 'SHABRINA ARSYANTI RAYHANI', NULL, 'KOMP. UNISBA JL. UNISBA RAYA NO.96 RT 002 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2007-05-06', NULL, NULL, NULL, 0, 0, '4', '3204064605070002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1212, '001212', NULL, 'DADANG KURNIA', NULL, 'JL. UNISBA RAYA NO.164 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1971-11-28', NULL, NULL, NULL, 0, 0, '4', '3204062811710002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1213, '001213', NULL, 'IHSANA SABRIANI BORUALOGO', NULL, 'PERUMAHAM UNISBA JL. UNISBA I NO.16 RT 001 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1968-05-31', NULL, NULL, NULL, 0, 0, '4', '3204067105680003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1214, '001214', NULL, 'JAMILAH H.SANDIAH', NULL, 'JL. SADANG LUHUR V NO.2 RT 3 RW 15 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1983-12-23', NULL, NULL, NULL, 0, 0, '4', '3273026312830006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1215, '001215', NULL, 'INTAN RARA SETIAWATI', NULL, 'JL. BABAKAN SARI III NO.321 RT 007 RW 009 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1995-07-21', NULL, NULL, NULL, 0, 0, '4', '3672016107950002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1216, '001216', NULL, 'RAMKA MUHAMAD NABIL', NULL, 'JL.ANTASARI V NO.1 RT 1 RW 17 ANTAPANI KIDUL ANTAPANI KOTA BANDUNG JAWA BARAT', '2002-11-12', NULL, NULL, NULL, 0, 0, '4', '3273201211020003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1217, '001217', NULL, 'MUHAMMAD AZRYAL RANGGA PRAMODYA', NULL, 'KP. CIHUNI RT 001 RW 001 CIHUNI PASAWAHAN PURWAKARTA JAWA BARAT', '2001-05-28', NULL, NULL, NULL, 0, 0, '4', '3214102805010004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1218, '001218', NULL, 'MAULINA SUKMA WIJAYA', NULL, 'KP.BUNIWANGI RT 004 RW 003 MEKARWANGI LEMBANG BANDUNG BARAT JAWA BARAT', '2003-05-22', NULL, NULL, NULL, 0, 0, '4', '3217016205030005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1219, '001219', NULL, 'AZHARI FADHILAH', NULL, 'Dusun Sumber Bakti RT 005 RW 002 CILANDAK LOR ANJATAN INDRAMAYU JAWA BARAT', '2002-06-09', NULL, NULL, NULL, 0, 0, '4', '3212230906020003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1220, '001220', NULL, 'FUTRI PURNAMA SARI', NULL, 'KP. KOBAK PASIR RT 01 RW 01', '2003-12-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1221, '001221', NULL, 'FAHAD NURHOLIS', NULL, 'CIREBON', '2004-11-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1222, '001222', NULL, 'REZA RIZQIA OKTAVIAN', NULL, 'KP CANGKUDU RT 019 RW 005 WARGAKERTA SUKARAME TASIKMALAYA JAWA BARAT', '2002-10-13', NULL, NULL, NULL, 0, 0, '4', '3206261310020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1223, '001223', NULL, 'AFRI AHYA SUARDI', NULL, 'DUSUN SUKAJAYA RT 018 RW 009 DAYEUHLUHUR TEMPURAN KARAWANG JAWA BARAT', '2003-04-23', NULL, NULL, NULL, 0, 0, '4', '3215202304030002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1224, '001224', NULL, 'RIZKA FEBRIANTI M', NULL, 'KARAWANG', '2004-03-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1225, '001225', NULL, 'NUR FITA SIRING', NULL, 'JL. UTARUM KAMPUNG TRIKORA KABUPATEN KAIMANA', '2002-03-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1226, '001226', NULL, 'PIA PUSPITASARI', NULL, 'KP. CIGADOG RT 001 RW 006 SUKARAME CARINGIN GARUT JAWA BARAT', '2003-07-09', NULL, NULL, NULL, 0, 0, '4', '3205364907030003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1227, '001227', NULL, 'ANDI ISRA MUHAEFA', NULL, 'MAKASSAR', '2003-07-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1228, '001228', NULL, 'RA. NOFFA SULTHANAH', NULL, 'JL. TITIMPLIK NO. 30/151C', '2004-07-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1229, '001229', NULL, 'ABDUL AZIZ AKMAL', NULL, 'JL. SUKANEGLA NO. 38 RT 02 RW 05', '2001-09-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1230, '001230', NULL, 'ZAKI RULLAH', NULL, 'DUSUN COT WEU RT 0 RW null ULEE LHAT MONTASIK ACEH BESAR ACEH', '2002-01-24', NULL, NULL, NULL, 0, 0, '4', '1106232401020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1231, '001231', NULL, 'ETIKA MAHERTY', NULL, 'JL. KEBON BIBIT GANG H. IJAS', '2002-05-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1232, '001232', NULL, 'FUJIA MESARANI', NULL, 'JL. TAMANSARI ATAS', '2001-10-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1233, '001233', NULL, 'SITI NURLAELI LUTFI', NULL, 'KOPO, BANDUNG', '2001-12-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1234, '001234', NULL, 'ADHITYA PRAYINGGA', NULL, NULL, '2002-02-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1235, '001235', NULL, 'AJENG RORO DWIUTAMY', NULL, 'JL. DEWI SARTIKA 2', '1999-10-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1236, '001236', NULL, 'DEVA AKBAR PATURAHMAN', NULL, 'KP CIPICUNG RT 3 RW 1 BALEENDAH BALEENDAH BANDUNG JAWA BARAT', '2001-12-16', NULL, NULL, NULL, 0, 0, '4', '3204321612010019', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1237, '001237', NULL, 'SANIAH FITRIYANI', NULL, 'KP.BONCERET RT 006 RW 010 RANCAPANGGUNG CILILIN BANDUNG BARAT JAWA BARAT', '2002-12-01', NULL, NULL, NULL, 0, 0, '4', '3217114112020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1238, '001238', NULL, 'ISYAH', NULL, 'SUKAJAYA KABUPATEN INDRAMAYU JAWA BARAT', '2000-08-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1239, '001239', NULL, 'MOHAMMAD NOER HABIEB', NULL, NULL, '2003-12-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1240, '001240', NULL, 'RIZKY FAUZI RIKIN', NULL, 'KP. HAURWANGI RT 2 RW 2 SUKAMELANG SUBANG SUBANG JAWA BARAT', '1988-03-07', NULL, NULL, NULL, 0, 0, '4', '3203010703870015', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1241, '001241', NULL, 'ISRA MI\'RAJ', NULL, 'JL. MALLOMBASSANG NO. 39 RT 002 RW 001 JONGAYA TAMALATE KOTA MAKASSAR SULAWESI SELATAN', '2003-10-01', NULL, NULL, NULL, 0, 0, '4', '7408134110040001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1242, '001242', NULL, 'SINTA ASANAH', NULL, 'KP. BARUTUNGGUL DESA ALAMENDAH', '2001-01-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1243, '001243', NULL, 'LINTANG NURUL FATIMAH', NULL, 'PERUM GRIYA PESONA ALAM A1 NO. 07 KECAMATAN SUMEDANG', '2002-10-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1244, '001244', NULL, 'BERLIANA SITI MARCHIANI', NULL, 'PERUMAHAN GENTING PURI JL. MEDAN BLOK 5 NO. 8', '2003-03-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1245, '001245', NULL, 'NURUL PADILA SITUJU', NULL, 'JL. JEND. SUDIRMAN RT 2 RW 2 SONGKA WARA SELATAN KOTA PALOPO SULAWESI SELATAN', '2002-07-24', NULL, NULL, NULL, 0, 0, '4', '7373086407020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1246, '001246', NULL, 'SALSABILA SYAZWINA LUKMAN', NULL, 'JL. DANAU SEMAYANG NO. 91 G HOUSE', '2003-10-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1247, '001247', NULL, 'DAFNIYA KAMILA CHANDRA TAUSIYAH DZIKRI', NULL, 'JL. TAMANSARI BAWAH NO. 38/59 RT 04 RW 20', '2002-10-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1248, '001248', NULL, 'KEIZIA FIDELIA SURANTHA T', NULL, NULL, '2003-12-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1249, '001249', NULL, 'KAYLA NURUL A', NULL, 'JL. AHMAD YANI NO. 157 SERANG', '2003-02-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1250, '001250', NULL, 'CHERTA ALIFIA EL DIVA', NULL, 'KOMP. PERMATA BIRU R-150 RT 04 RW 20 KABUPATEN BANDUNG', '2002-03-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1251, '001251', NULL, ' ', NULL, 'DUSUN KIARAPAYUNG RT 001 RW 001 KIARAPAYUNG RANCAH CIAMIS JAWA BARAT', '1998-08-26', NULL, NULL, NULL, 0, 0, '4', '3207156608980001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1252, '001252', NULL, 'ANISA FITRIYA', NULL, NULL, '2002-06-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1253, '001253', NULL, 'GRANETA HASANA PUTRA', NULL, 'JL. PANTAI INDAH TANJUNG PINANG', '2000-06-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1254, '001254', NULL, 'MOCHAMMAD RAFY RAIHAN', NULL, 'KOMPLEK UNISBA JL. UNISBA NO. 5 RT 1 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2000-04-10', NULL, NULL, NULL, 0, 0, '4', '3204061004000003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1255, '001255', NULL, 'HENNY ROHAETI', NULL, 'JL.TAMANSARI BAWAH NO.83/59 RT 008 RW 020 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1957-01-16', NULL, NULL, NULL, 0, 0, '4', '3273095601570002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1256, '001256', NULL, 'ZASKHYA ANDRETTA', NULL, 'JL. KESAMBI GANG LEDENG NO. 22 RT 04 RW 01 KOTA CIREBON', '2002-04-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1257, '001257', NULL, 'NURLIA KAMUSA THOFIR', NULL, 'JL. TAMANSARI BAWAH NO. 24/59 KOTA BANDUNG', '2001-06-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1258, '001258', NULL, 'SELLY SHINTIYAWATI', NULL, 'JL. SUKAGALIH GG. PAK ELAS 6 RT 4 RW 8 KOTA BANDUNG', '2001-09-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1259, '001259', NULL, 'KHAYRA FATIMATUZZAHRA', NULL, 'JL.MERDEKA NO.22 RT 2 RW 6 BABAKAN CIAMIS SUMUR BANDUNG KOTA BANDUNG JAWA BARAT', '2022-04-13', NULL, NULL, NULL, 0, 0, '4', '3273191710160', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1260, '001260', NULL, 'RIDWAN NURUSALAM', NULL, 'DUSUN GUNUNG SAWUNG 24/9', '2002-09-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1261, '001261', NULL, 'MUHAMMAD DONY OKTARI', NULL, 'LORONG BERSAMA PERUM GRIA ADIVA ASRI BLOK D1 RT 48 RW null KENALI BESAR ALAM BARAJO KOTA JAMBI JAMBI', '2001-10-17', NULL, NULL, NULL, 0, 0, '4', '1505051711010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1262, '001262', NULL, 'FAQIH FAISAL RA', NULL, NULL, '2003-08-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1263, '001263', NULL, 'IIS ROSITA', NULL, 'JL. COM. UD. SUPADIO GG. HANURA NO. 145/72', '2000-02-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1264, '001264', NULL, 'AKHMAD FAUZAN KAROMI', NULL, 'JL. SULTAN SULAIMAN GG.AMALIAH I RT 6 RW null SAMBUTAN SAMBUTAN KOTA SAMARINDA KALIMANTAN TIMUR', '1997-11-15', NULL, NULL, NULL, 0, 0, '4', '1471041511970021', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1265, '001265', NULL, 'RANDI ATMAJA', NULL, 'JL. PARDI SAID RT 05 RW 03', '2003-09-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1266, '001266', NULL, 'FATHIYA RAHMA', NULL, 'JL. LINGGAWASTU NO. 85', '2000-03-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1267, '001267', NULL, 'OKI MAULANA', NULL, 'SINOM RT 4 RW 13 JATIHANDAP MANDALAJATI KOTA BANDUNG JAWA BARAT', '1990-10-05', NULL, NULL, NULL, 0, 0, '4', '3273300510900003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1268, '001268', NULL, 'FAISAL MAULANA', NULL, 'JL KAPT DAMSUR GG BAYU I NO 73 RT 002 RW 004 KEBONBARU KEJAKSAN KOTA CIREBON JAWA BARAT', '1997-03-02', NULL, NULL, NULL, 0, 0, '4', '3274030203970001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1269, '001269', NULL, 'MUHAMAD YOPI RANGGA', NULL, 'KP.MALINGPING RT 2 RW 8 TENJOLAYA CICALENGKA BANDUNG JAWA BARAT', '1988-07-05', NULL, NULL, NULL, 0, 0, '4', '3204250507880009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1270, '001270', NULL, 'VERA SEPTIAWATI', NULL, 'KOMP. GBA-1  BLOK. E-45 RT 5 RW 14 BOJONGSOANG BOJONGSOANG BANDUNG JAWA BARAT', '1987-09-09', NULL, NULL, NULL, 0, 0, '4', '3204084909870003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1271, '001271', NULL, 'YUKE ANDRIANE', NULL, 'KOMP.CIGADUNG VALLEY D.15 RT 1 RW 6 CIGADUNG CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1979-07-06', NULL, NULL, NULL, 0, 0, '4', '3273184607790002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1272, '001272', NULL, 'RICKY AYU FEBRIANTO', NULL, 'JL.CISARANTEN KULON RT 6 RW 5 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '1984-02-21', NULL, NULL, NULL, 0, 0, '4', '3273242102840004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1273, '001273', NULL, 'MUTHI\'AH AZIZAH', NULL, 'JL.PASEBAN V NO.6 RT 4 RW 8 CIPADUNG KULON PANYILEUKAN KOTA BANDUNG JAWA BARAT', '2007-01-26', NULL, NULL, NULL, 0, 0, '4', '3273286601070003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1274, '001274', NULL, 'KINANTI ABHYAKSA', NULL, 'JL.JAGO NO.16 CIBADUYUT PERMAI RT 3 RW 2 CIBADUYUT KIDUL BOJONGLOA KIDUL KOTA BANDUNG JAWA BARAT', NULL, NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1275, '001275', NULL, 'YANTI DAMAYANTI', NULL, 'JL.ANTAWANGI NO.19 KOMP.ANTABARU ENDAH RT 2 RW 4 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1979-05-29', NULL, NULL, NULL, 0, 0, '4', '3573046905790008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1276, '001276', NULL, 'JESI ANDREAN', NULL, NULL, '2004-01-09', NULL, NULL, NULL, 0, 0, '4', '3273164901040018', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1277, '001277', NULL, 'NADIYYA SHILMA AZIZAH', NULL, 'JL. SILIWANGI GANG H. MAKSUDI RT 03 RW 06 SUKABUMI', '2003-04-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1278, '001278', NULL, 'DINDA PUTRI WIDIANI', NULL, 'KP. PAKEMIATAN RT 04 RW 02 KECAMATAN CIKATOMAS', '2003-05-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1279, '001279', NULL, 'AIRA FAUZIAH', NULL, 'JL. CIMANGLIO RT 01 RW 05 DESA PADAMULYA', '2003-03-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1280, '001280', NULL, 'CHALISTYA TSANIYA', NULL, NULL, '2001-09-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1281, '001281', NULL, 'DADAH JUBAEDAH', NULL, 'JL. TERUSAN CIBADUYUT ANG.MEKAR KAV.43 RT 3 RW 22 CANGKUANG KULON DAYEUHKOLOT BANDUNG JAWA BARAT', '1959-10-04', NULL, NULL, NULL, 0, 0, '4', '3204124410590001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1282, '001282', NULL, 'RAISSA SAVA W', NULL, NULL, '2003-04-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1283, '001283', NULL, 'CHYNTIA ARNITA INDAH SM', NULL, 'CIBURIAL', '2003-06-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1284, '001284', NULL, 'YURIFA PUTRI SALSABILA', NULL, 'JL. IBU NOCH KARTANEGARA NO.18-20 RT 1 RW 10 SUKAMENTRI GARUT KOTA GARUT JAWA BARAT', '2004-05-19', NULL, NULL, NULL, 0, 0, '4', '3205016905040004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1285, '001285', NULL, 'JUSTIKA AINUN MUFTI', NULL, 'KP CISOROK RT 1 RW 2 CITAMBA CIAWI TASIKMALAYA JAWA BARAT', '1998-11-08', NULL, NULL, NULL, 0, 0, '4', '3206364811980004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1286, '001286', NULL, 'RIMA JULIYA', NULL, 'RANCASAWO RT 001 RW 018 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1995-07-12', NULL, NULL, NULL, 0, 0, '4', '3204295207950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1287, '001287', NULL, 'IR.RONA AIRANI', NULL, 'KAWALUYAAN INDAH XII NO.1F RT 1 RW 4 JATI SARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1973-06-24', NULL, NULL, NULL, 0, 0, '4', '3273226406730009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1288, '001288', NULL, 'HALLY NUR AFLAH', NULL, 'KP. CIRANYANG RT 1 RW 4 MEKARJAYA BAYONGBONG GARUT JAWA BARAT', '1995-12-22', NULL, NULL, NULL, 0, 0, '4', '3205176212950002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1289, '001289', NULL, 'ASHRI NURUL FAUZIAH S.SOS', NULL, 'KP. PASIR PANJANG RT 3 RW 6 JAGABAYA CIMAUNG BANDUNG JAWA BARAT', '1995-11-09', NULL, NULL, NULL, 0, 0, '4', '3204174911950001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1290, '001290', NULL, 'MUHAMMAD ULWAN RAIS EL-IRFAN', NULL, 'JL.SADANG LUHUR NO.25 RT 2 RW 15 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '1997-08-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1291, '001291', NULL, 'AGUS MUMUNG SATYA NUGRAHA', NULL, 'JL.SUKAMULYA RT 5 RW 10 KOPO BOJONGLOA KALER KOTA BANDUNG JAWA BARAT', '1968-08-29', NULL, NULL, NULL, 0, 0, '4', '3273042908680002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1292, '001292', NULL, 'DEDEH CICIH WIARSIH', NULL, 'JL.CIKAJANG 16 NO.6 RT 2 RW 21 ANTAPANI TENGAH ANTAPANI KOTA BANDUNG JAWA BARAT', '1965-10-20', NULL, NULL, NULL, 0, 0, '4', '3273206010650002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1293, '001293', NULL, 'YUYUN NURAINI', NULL, 'BABAKAN 30 A RT 002 RW 001 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1970-06-10', NULL, NULL, NULL, 0, 0, '4', '3204065006700011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1294, '001294', NULL, 'ARSENALLA ARSA PRANADITI', NULL, 'JL. CUKANG KAWUNG NO.84/149A', '2016-09-01', NULL, NULL, NULL, 0, 0, '4', '3273180109160001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1295, '001295', NULL, 'SABINA CHAIRUN NAJWA', NULL, 'PASAR RANTAU PANJANG RT 002 RW 001 PASAR RANTAU PANJANG TABIR  MERANGIN JAMBI', '2002-08-22', NULL, NULL, NULL, 0, 0, '4', '1502056208020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1296, '001296', NULL, 'ANGGITA NURUL FATIMAH', NULL, 'JL. KOLONEL MASTURI 61/61', '2003-01-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1297, '001297', NULL, 'FARELL HAKEEM IHZA', NULL, 'KOMPLEK GIRI MEKAR PERMAI', '2004-08-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1298, '001298', NULL, 'ANITA SYAHRANI', NULL, 'JL. BABAKAN TAROGONG RT 06 RW 05', '2003-07-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1299, '001299', NULL, 'ASTRID ADINDA PERMANA', NULL, 'JL. PELDA RE. SURYANTA GG. SWADAYA', '2000-08-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1300, '001300', NULL, 'FANNY ARDIANNY', NULL, 'JL.PAMEUNGPEUK 4 NO.11 RT 001 RW 004 ANTAPANI WETAN ANTAPANI KOTA BANDUNG JAWA BARAT', '1995-12-25', NULL, NULL, NULL, 0, 0, '4', '3273206512950003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1301, '001301', NULL, 'JUVA RIKHY HAGIA HERIADY', NULL, 'TAMAN MUTIARA II A NO. 17 CIMAHI', '2001-07-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1302, '001302', NULL, 'YESSY MIHARJA', NULL, 'JL.IR.H.JUANDA NO.10 RT 004 RW 003 CITARUM BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1962-02-21', NULL, NULL, NULL, 0, 0, '4', '3273096102620001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1303, '001303', NULL, 'AULIA TAZKI', NULL, 'PERUM KARABA INDAH BLOK R NO. 10 KAB. KARAWANG', '2001-02-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1304, '001304', NULL, 'RAHMAT SYAFAAT', NULL, 'DUSUN ZEKY RT 01 RW 01', '2002-11-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1305, '001305', NULL, 'ADILA SORAYA', NULL, 'JL. NAGREG II RT 02 RW 08', '2002-10-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1306, '001306', NULL, 'ALYA SALSABILA ZAID', NULL, 'JL. PEMUDA ASLI I NO. 37', '2004-03-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1307, '001307', NULL, 'FRISKA PUTRI L', NULL, 'JL. BABAKAN CIAMIS NO. 19/58', '2001-04-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1308, '001308', NULL, 'SHALWADIRA NOERIZHA', NULL, 'KP. BALAKANG KALAPA DUA RT 02 RW 03', '2002-12-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1309, '001309', NULL, 'SARTIKA NURHASANAH', NULL, 'JL. PADJAJARAN NO. 7 RT 04 RW 04', '2002-04-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1310, '001310', NULL, 'DIDIN WAHYUDIN', NULL, 'JL.PELESIRAN NO.136/156 RT 4 RW 6 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '1985-07-13', NULL, NULL, NULL, 0, 0, '4', '3273221307850001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1311, '001311', NULL, 'REYHAN KURNIA WARDHANA', NULL, 'SERMA MUHTAR BARU BLOK CILEMPED RT 4 RW 5 SITU SUMEDANG UTARA SUMEDANG JAWA BARAT', '2004-06-11', NULL, NULL, NULL, 0, 0, '4', '3211181106040001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1312, '001312', NULL, 'CINTIA SARI KARTIKA', NULL, 'JL. CITEPUS II NO. 54 RT 04 RW 06', '2001-12-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1313, '001313', NULL, 'BUNGA SESILYA GUNAWAN', NULL, 'LINGK. SUKAWERA RT 15 KELURAHAN TARIKOLOT 6', '2001-11-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1314, '001314', NULL, 'JIHAN RAVANY', NULL, 'BUMI PANYAWANGAN CLUSTER MAHONI ASRI 2 NO. 11', '2003-02-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1315, '001315', NULL, 'NURUL LATIFAH', NULL, 'JL.AWI BITUNG NO.44 RT 001 RW 007 CICADAS CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1979-05-09', NULL, NULL, NULL, 0, 0, '4', '3273144905790001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1316, '001316', NULL, 'RADEN MUHAMMAD ALWAN FARIS FADLIRULLAH', NULL, 'JL. MERAH DELIMA RAYA BLOK C1 NO. 20', '2003-05-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1317, '001317', NULL, 'AZZAHRA NASWAKHANSA U', NULL, 'JL. ANDROMEDA ASRI NO. 9', '2002-09-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1318, '001318', NULL, 'BERLIANA NURHALIZA KUSUMAH', NULL, 'JL. BINTAN B144 KOMP. TNI AL JATIBENING', '2003-07-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1319, '001319', NULL, 'ANDIKA TEGUH PRAYOGA', NULL, 'JL. SUKAGALIH NO. 90', '2003-06-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1320, '001320', NULL, 'AATHIIKA MUTIARA MELATI', NULL, 'MADIUN', '2003-08-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1321, '001321', NULL, 'ANINDA RAHAYU PANGESTI', NULL, 'KUBANGKUUL RT 07 RW 08 DUSUN SINDANG DESA RANCAH', '2002-09-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1322, '001322', NULL, 'WANDA ARINI ALMA NAFISYA', NULL, 'KOMP. TWI FWB 24 NO. 05 RT 001 RW 006 WARNASARI CITANGKIL KOTA CILEGON BANTEN', '2007-07-18', NULL, NULL, NULL, 0, 0, '4', '3672085807070002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1323, '001323', NULL, 'MUHAMMAD FADIL NUGRAHA', NULL, 'JL. PLERED 9 NO. 14 RT 03 RW 11 ANTAPANI TENGAH', '2004-04-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1324, '001324', NULL, 'AININ BAISTI FAUZIYAH', NULL, 'PERUMAHAN GRIYA BUKIT CIKALAHANG BLOK BI NO. 3-4', '2003-05-10', NULL, NULL, NULL, 0, 0, '4', '3209165005030003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1325, '001325', NULL, 'EGI RELIGIA', NULL, 'JL. SYARIF HIDAYATULLAH RT 25 RW 0 TUNGKAL II TUNGKAL ILIR TANJUNG JABUNG BARAT JAMBI', '1995-03-17', NULL, NULL, NULL, 0, 0, '4', '1506025703950006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1326, '001326', NULL, 'MUHAMMAD AULIA RAHMAN', NULL, NULL, '1999-11-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1327, '001327', NULL, 'AHMAD HUDY ARIANATA', NULL, 'BINTANG ALAM BLOK U NO. 27 RT 37 RW 12', '2004-01-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1328, '001328', NULL, 'MUHAMMAD RYAAS RAMADHAN', NULL, 'VIP BLOK I-24 NO. 26 TELUK PUCUNG BEKASI', '2001-11-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1329, '001329', NULL, 'CAHYA AGUNG NUGRAHA', NULL, 'DUSUN KARANGANYAR RT 004 RW 001 CIPEDES CINIRU KUNINGAN JAWA BARAT', '1999-03-23', NULL, NULL, NULL, 0, 0, '4', '3208022303990005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1330, '001330', NULL, 'MOCHAMMAD ZAKY ALIFYAN MAULANA', NULL, 'JL. PELANGI II NO. 23', '2003-07-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1331, '001331', NULL, 'HILDIA AZZAHRA', NULL, 'JL. PETA GG. JAMHARI RT 04 RW 01 NO. 47/95', '2003-04-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1332, '001332', NULL, 'PUPUT AULIA TOLOA', NULL, 'LABUHA KABUPATEN HALMAHERA SELATAN', '2002-09-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1333, '001333', NULL, 'MUHAMMAD FIKRI ABDULLAH', NULL, 'JL. ABADI III DALAM NO. C5', '2002-01-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1334, '001334', NULL, 'NAIMA NUR AZNA', NULL, 'JL.SANGKURIANG T-3 RT 2 RW 12 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2012-06-28', NULL, NULL, NULL, 0, 0, '4', '3273026806120003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1335, '001335', NULL, 'IFAN ARDIANSYAH', NULL, 'KP. PASIR GARU RT 02 RW 05 DESA CIKADONGDONG', '2001-07-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1336, '001336', NULL, 'PUTRI NURUL ADILAH', NULL, 'GARUT', '2004-03-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1337, '001337', NULL, 'UMUL KAMILAH', NULL, 'JL.KOMP UNISBA NO.125 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1968-04-04', NULL, NULL, NULL, 0, 0, '4', '3204064404680003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1338, '001338', NULL, 'AYUNITA LESTARI', NULL, 'SUKASARI I NO.142-B RT 4 RW 1 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2002-03-09', NULL, NULL, NULL, 0, 0, '4', '3273024903000008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1339, '001339', NULL, 'IBRAHIM ADYA DZAKIR KHALIQ', NULL, 'SUKASARI I NO.142-B RT 004 RW 001 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2021-08-27', NULL, NULL, NULL, 0, 0, '4', '3273022708210002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1340, '001340', NULL, 'MUHAMMAD ADYA GHIBRAN ALFARIZQI', NULL, 'SUKASARI I NO.142-B RT 004 RW 001 SEKELOA COBLONG KOTA BANDUNG JAWA BARAT', '2019-11-21', NULL, NULL, NULL, 0, 0, '4', '3273022111190002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1341, '001341', NULL, 'ALISA DWI MUSTIKA', NULL, 'KP. SUKAASIH RT 03 RW 03', '2003-07-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1342, '001342', NULL, 'ZAMZAM IMANUDIN', NULL, 'KP. PULO RT 05 RW 03 SUKARAYA', '2000-10-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1343, '001343', NULL, 'ALWAHDINI', NULL, 'JL. GEGERKALONG', '1999-12-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1344, '001344', NULL, 'NAZWA AULYA SRIYADI', NULL, 'CITRARAYA CITY TERRACE HILL BLOK.A.10/19 RT 13 RW 1 PEMATANG GAJAH JAMBI LUAR KOTA MUARO JAMBI JAMBI', '2004-02-03', NULL, NULL, NULL, 0, 0, '4', '1505014302040006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1345, '001345', NULL, 'RAFLI MAHESA DAYU', NULL, 'BELITUNG', '2002-09-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1346, '001346', NULL, 'IRA AULIA P', NULL, 'LINGAR JAYA DALAM', '2002-05-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1347, '001347', NULL, 'HAFYZA MAGHFIRAINY A', NULL, 'JL. PONDOK BARU NO. 11B', '2002-06-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1348, '001348', NULL, 'ALIEFVYAN FACHRI GEMPITA', NULL, 'JL. VETERAN NO. 150 PURWAKARTA', '2001-04-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1349, '001349', NULL, 'RIDWAN DHARMAWAN', NULL, 'PERUM NUANSA VALLEY REGENCY BLOK B NO. 17 RT 002 RW 002 CIKADUT CIMENYAN BANDUNG JAWA BARAT', '1985-02-17', NULL, NULL, NULL, 0, 0, '4', '3204081702860007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1350, '001350', NULL, 'DEWI MULYANI', NULL, 'JL.CIKAMPEK 5 NO.34 RT 005 RW 006 ANTAPANI TENGAH ANTAPANI KOTA BANDUNG JAWA BARAT', '1981-01-02', NULL, NULL, NULL, 0, 0, '4', '3273144201810011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1351, '001351', NULL, 'YUDA DHARMA PUTRA', NULL, 'JL. BOJONG KONENG NO.98 B RT 3 RW 13 SUKAPADA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1991-06-05', NULL, NULL, NULL, 0, 0, '4', '3273180506910012', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1352, '001352', NULL, 'MUHAMMAD HANIF MUSYAFFA', NULL, 'GG. PERIKANAN II RT 004 RW 005 PELINDUNG HEWAN ASTANA ANYAR KOTA BANDUNG JAWA BARAT', '2002-12-22', NULL, NULL, NULL, 0, 0, '4', '3204072212020002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1353, '001353', NULL, 'SUBUR HERMANTO', NULL, 'JL.CIKUTRA BARU RAYA NO.17 RT 1 RW 7 NEGLASARI CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1956-04-11', NULL, NULL, NULL, 0, 0, '4', '3273181104560002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1354, '001354', NULL, 'DIANI ANGGRAINI', NULL, 'JL.CIKUTRA BARU RAYA NO.17 RT 1 RW 7 NEGLASARI CIBEUNYING KALER KOTA BANDUNG JAWA BARAT', '1960-09-10', NULL, NULL, NULL, 0, 0, '4', '3273185009600004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1355, '001355', NULL, 'SHIRLEY SEPIA NABILA', NULL, 'JL. KEMBAR VIII NO. 67 RT 05 RW 06', NULL, NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1356, '001356', NULL, 'MUHAMMAD ATHILA SHAQUILLE', NULL, 'JL.PELESIRAN NO.136/156 RT 004 RW 006 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '2015-12-06', NULL, NULL, NULL, 0, 0, '4', '3273020612150001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1357, '001357', NULL, 'METHA NAHDA AFRILIYA', NULL, 'BABAKAN PEUNDEUY RT 03 RW 05', '2002-04-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1358, '001358', NULL, 'WESTI RIANI', NULL, 'ANGREK RESIDENCE B4 RT 001 RW 005 SUKAMULYA CINAMBO KOTA BANDUNG JAWA BARAT', '1963-03-04', NULL, NULL, NULL, 0, 0, '4', '3273244403630006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1359, '001359', NULL, 'SIGIT HARYADI', NULL, 'ANGREK RESIDENCE B4 RT 001 RW 005 SUKAMULYA CINAMBO KOTA BANDUNG JAWA BARAT', '1958-05-13', NULL, NULL, NULL, 0, 0, '4', '3273241305590005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1360, '001360', NULL, 'SEPTIAWAN SANTANA KURNIA', NULL, 'JL. DEWI SARTIKA NO. 16 RT 3 RW 1 CICALENGKA KULON CICALENGKA BANDUNG JAWA BARAT', '1964-09-06', NULL, NULL, NULL, 0, 0, '4', '3204250609640002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1361, '001361', NULL, 'SYIFA AL-FATHIR MUSDALIFAH', NULL, 'JL.KEBON KEMBANG NO.224 RT 2 RW 12 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1998-04-18', NULL, NULL, NULL, 0, 0, '4', '3273015804980006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1362, '001362', NULL, 'HERU PRATIKNO', NULL, 'PERUM NUANSA INDAH CIOMAS BLOK  A 3 NO.16 RT 3 RW 16 PAGELARAN CIOMAS BOGOR JAWA BARAT', '1986-12-10', NULL, NULL, NULL, 0, 0, '4', '3216061012860011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1363, '001363', NULL, 'SALSABILA MESSA ZAHRA', NULL, 'JL. PONDOK INDAH MELATI BLOCK BV NO 4 RT 007 RW 002 TEMBERAN BUKIT INTAN KOTA PANGKAL PINANG KEP. BANGKA BELITUNG', '2003-09-24', NULL, NULL, NULL, 0, 0, '4', '1971016409030004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1364, '001364', NULL, 'INTAN NURRACHMI', NULL, 'KOMP.UJUNGBERUNG INDAH F-12  RT 8 RW 11 CIGENDING UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '1985-07-26', NULL, NULL, NULL, 0, 0, '4', '3273266607850003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1365, '001365', NULL, 'ALMAIRA SHIDQIA', NULL, 'KOMP.UJUNGBERUNG INDAH F-12  RT 008 RW 011 CIGENDING UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '2013-08-28', NULL, NULL, NULL, 0, 0, '4', '3273266808130003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1366, '001366', NULL, 'RAMLAN SASMITA', NULL, 'JL.KOPO GG.BBK.BARU I NO.176 RT 2 RW 4 MARGASUKA BABAKAN CIPARAY KOTA BANDUNG JAWA BARAT', '1943-11-02', NULL, NULL, NULL, 0, 0, '4', '3273030211430001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1367, '001367', NULL, 'RIZQY HAKIKI', NULL, 'JL PARAKAN PANJANG RT 1 RW 2 CIBEUNYING CIMENYAN BANDUNG JAWA BARAT', '1997-04-02', NULL, NULL, NULL, 0, 0, '4', '3204064204970004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1368, '001368', NULL, 'PUTRI MAULIA FANNY', NULL, 'TAMAN GRAGHA ASRI BLOK G2 NO. 4 KOTA SERANG', '2000-06-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1369, '001369', NULL, 'SANIA FADILA', NULL, 'DZEKO RECIDENCE, KOTO TANGAH, PAYAKUMBAH BARAT', '2002-02-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1370, '001370', NULL, 'REZA PRATAMA', NULL, 'KOMP. CIWASTRA INDAH C NO.36 RT 008 RW 015 MARGASARI BUAHBATU KOTA BANDUNG JAWA BARAT', '1991-08-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1371, '001371', NULL, 'MUHAMMAD EVI FUADY', NULL, 'JL.PASIR KENCANA III M NO.5 RT 004 RW 008 MEKARJAYA RANCASARI KOTA BANDUNG JAWA BARAT', '1977-07-12', NULL, NULL, NULL, 0, 0, '4', '3273231207770008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1372, '001372', NULL, 'MUHAMMAD ELDRID AL\'FAIZ', NULL, 'JL.PASIR KENCANA III M NO.5 RT 004 RW 008 MEKARJAYA RANCASARI KOTA BANDUNG JAWA BARAT', '2014-01-28', NULL, NULL, NULL, 0, 0, '4', '3273232801140002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1373, '001373', NULL, 'IVAN CHOFYAN', NULL, 'KOMPLEK PERUM UNISBA JL. UNISBA VIII NO. 160', '1961-12-03', NULL, NULL, NULL, 0, 0, '4', '3204060312610001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1374, '001374', NULL, 'FAUZAN AKBAR RAMADHAN', NULL, 'JL.PAPANGGUNGAN NO.90 RT 005 RW 009 KEBON KANGKUNG KIARACONDONG KOTA BANDUNG JAWA BARAT', '1999-12-24', NULL, NULL, NULL, 0, 0, '4', '3273162412990010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1375, '001375', NULL, 'FATHAN AZIZI RAYHANA MADANI', NULL, 'GRIYA MANDALA PERMAI RT 004 RW 013 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2012-03-20', NULL, NULL, NULL, 0, 0, '4', '3204062003120003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1376, '001376', NULL, 'UMAR NAHIDL FAUZI', NULL, 'KP.PASAR KEMIS RT 001 RW 014 MANGGAHANG BALEENDAH BANDUNG JAWA BARAT', '2016-05-26', NULL, NULL, NULL, 0, 0, '4', '3204322605160005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1377, '001377', NULL, 'TATI SUMIATI', NULL, 'KP. BABAKAN RT 001 RW 001 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', '1969-08-28', NULL, NULL, NULL, 0, 0, '4', '3204066808690003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1378, '001378', NULL, 'RYANTY DERWENTYANA NAZHAR', NULL, 'JL CIBANGKONG 99/120 RT 5 RW 8 CIBANGKONG BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1981-10-24', NULL, NULL, NULL, 0, 0, '4', '3273126410810018', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1379, '001379', NULL, 'AQILA ANALIA ZILA', NULL, 'JL. UNISBA XIII NO.274 RT 005 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2007-06-11', NULL, NULL, NULL, 0, 0, '4', '3204065107070003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1380, '001380', NULL, 'HAFISH ADNAN', NULL, 'JL.TAMANSARI BAWAH NO.1-E/59 RT 001 RW 020 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '2014-07-06', NULL, NULL, NULL, 0, 0, '4', '3203020607140002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1381, '001381', NULL, 'YENI YUNIATI', NULL, 'KOMP.BOUGENVILLE BLOK A NO.7 RT 6 RW 1 ANTAPANI KIDUL ANTAPANI KOTA BANDUNG JAWA BARAT', '1958-06-18', NULL, NULL, NULL, 0, 0, '4', '3273205806580002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1382, '001382', NULL, 'YUNIARTI', NULL, 'JL PESANTREN PERMAI III RT 2 RW 7 CIBABAT CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1981-06-26', NULL, NULL, NULL, 0, 0, '4', '3277036606810002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1383, '001383', NULL, 'MUHAMAD EAGAN RAMADHAN', NULL, 'JL.BARUNAGRI NO.78 RT 001 RW 011 SUKAJAYA LEMBANG BANDUNG BARAT JAWA BARAT', '1997-01-11', NULL, NULL, NULL, 0, 0, '4', '3217011101970003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1384, '001384', NULL, 'MUTIARA SALMA', NULL, 'KP. MANGGAHANG I', '2001-12-18', NULL, NULL, NULL, 0, 0, '4', '3204325812010010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1385, '001385', NULL, 'CHEIRA BABY TRIE', NULL, 'KP. PATURAMAN RT 04 RW 23 DESA LAMAJANG', '2002-10-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1386, '001386', NULL, 'ADILLA SALSABIL HAYA', NULL, 'KELURAHAN TANAH PERIUK RT 02 LUBUK LINGGAU', '2003-03-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1387, '001387', NULL, 'TANIA MUFLISHATUN NISA', NULL, 'KP. KATAPANG WETAN RT 02 RW 06', '2001-07-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1388, '001388', NULL, 'HASYA NADHIRAH FIRZA', NULL, 'JL. SEPAKAT NO. 29 RT 17 RW 04', '2004-06-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1389, '001389', NULL, 'SRI SUCI KIRANI', NULL, 'PARANG BAJI RT 001 RW 004 CAMBA CAMBA BATANG JENEPONTO SULAWESI SELATAN', '2002-11-13', NULL, NULL, NULL, 0, 0, '4', '7304045311020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1390, '001390', NULL, 'LAURA AUDINA', NULL, 'JL. TAMANSARI GANG KARYA LAKSANA NO. 58/51', '2003-03-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1391, '001391', NULL, 'KRISNA ADITIA PUTRA', NULL, 'KP. CITESPONG RT 03 RW 02 KABUPATEN BANDUNG', '2002-06-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1392, '001392', NULL, 'MUHAMMAD FAUZI ARIF', NULL, 'KP.PASAR KEMIS RT 1 RW 14 MANGGAHANG BALEENDAH BANDUNG JAWA BARAT', '1985-05-24', NULL, NULL, NULL, 0, 0, '4', '3273162405850001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1393, '001393', NULL, 'MOHAMAD TOHA NURHAKIM', NULL, 'KP. PASIR KUNCI DESA PASIR SARI RT 14 RW 05', '2003-04-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1394, '001394', NULL, 'MUSTHOFA KAMAL FAZA', NULL, 'JL. CISARANTEN KULON, KOMPLEK PESONA CISARANTEN INDAH NO. 55', '1982-06-11', NULL, NULL, NULL, 0, 0, '4', '3273141106820002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1395, '001395', NULL, 'WIDYA MASTARI', NULL, 'JL. H IMAM MUNANDAR GG. SADAR RT 1 RW 1 TANGKERANG LABUAI BUKIT RAYA KOTA PEKANBARU RIAU', '2002-06-25', NULL, NULL, NULL, 0, 0, '4', '1471076506020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1396, '001396', NULL, 'MOCHAMMAD FAISHAL', NULL, 'JL. BABAKAN CIANJUR NO. 67 RT 01 RW 02', '2000-09-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1397, '001397', NULL, 'ALTAMIS VIRENDRA HUSEN', NULL, 'BABAKAN 30 A RT 2 RW 1 CIBURIAL CIMENYAN BANDUNG JAWA BARAT', NULL, NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1398, '001398', NULL, 'DR.RINI IRIANTI SUNDARI, SH', NULL, 'JL.DAGO POJOK NO.3/161-C RT 5 RW 5 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1963-04-16', NULL, NULL, NULL, 0, 0, '4', '3273025604630001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1399, '001399', NULL, 'MUHAMMAD REY', NULL, 'JL.BABAKAN DESE RT 4 RW 6 KEBON WARU BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '2017-06-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1400, '001400', NULL, 'ARIP HIDAYATULLOH', NULL, 'KP BUGELALIS RT 002 RW 002 MARGASARI CIAWI TASIKMALAYA JAWA BARAT', '1989-02-09', NULL, NULL, NULL, 0, 0, '4', '3206360209890001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1401, '001401', NULL, 'SHERLY TRI SEPTIANI', NULL, 'SUKABUMI', '2004-09-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1402, '001402', NULL, 'SARI MULYATI', NULL, 'DESA AIR BIKUK KECAMATAN PONDOK SUGUH KOTA BENGKULU', '2001-09-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1403, '001403', NULL, 'INDAH NURFADILA', NULL, 'CIANJUR', '2002-01-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1404, '001404', NULL, 'ARUM SETIA NINGSIH', NULL, 'PALEMBANG', '2002-09-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1405, '001405', NULL, 'EKA TRESNA GUMELAR', NULL, 'BATURADEN TECHNO REGENCY NO.A-4 RT 1 RW 7 MEKARMULYA RANCASARI KOTA BANDUNG JAWA BARAT', '1983-03-05', NULL, NULL, NULL, 0, 0, '4', '3273230503830008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1406, '001406', NULL, 'AYUNING SAMALINDA', NULL, 'JL. SUKASENANG II NO. 30', '2003-10-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1407, '001407', NULL, 'RANDA RAHMATULLAH', NULL, 'DUSUN V PASAR DESA SRIJAYA MAKMUR', '2001-10-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1408, '001408', NULL, 'AURELIA PUTRI R', NULL, 'JL. TAMANSARI', '2002-09-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1409, '001409', NULL, 'RANY SELVYANTY', NULL, NULL, '2003-03-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1410, '001410', NULL, 'DEDE ISKANDAR', NULL, 'DUSUN CIBITUNG RT 001 RW 004 PADASUKA SUMEDANG UTARA SUMEDANG JAWA BARAT', '1984-02-12', NULL, NULL, NULL, 0, 0, '4', '3211171202840010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1411, '001411', NULL, 'RACHMA PUTRI', NULL, 'GG. RAMBUTAN RT 04 RW 17 KAUM KALER CIPAISAN PURWAKARTA', '2002-11-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1412, '001412', NULL, 'FUJIA PUTRI UTAMI', NULL, 'KP LEMBUR PANJANG RT 1 RW 8 CIHANJUANG PARONGPONG BANDUNG BARAT JAWA BARAT', '1986-08-18', NULL, NULL, NULL, 0, 0, '4', '3217025808860006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1413, '001413', NULL, 'RESTU SEKAR AGUSTIN', NULL, 'SUMEDANG', '2003-08-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1414, '001414', NULL, 'FABIAN FHADLY', NULL, 'JL. DENKI II NO. 106/203A 3/8,KOTA BANDUNG,REGOL,CIGERELENG', '1985-07-23', NULL, NULL, NULL, 0, 0, '4', '3273112307850004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1415, '001415', NULL, 'AURA NURUL QOLBI', NULL, 'VILLA KAUMAN INDAH BLOK B2 KABUPATEN KETAPANG', '2002-01-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1416, '001416', NULL, 'RISMA APRILIANI', NULL, 'CIREBON', '2002-04-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1417, '001417', NULL, 'YULIA SUCI FITRIANI', NULL, 'DUSUN PANGSOR 2 RT 15 RW 05', '2002-11-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1418, '001418', NULL, 'ANDYTA NAUFAL UTOMO', NULL, 'VILA DAGO TOL BLOK D1/5 RT 01 RW 19 ', '2003-09-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1419, '001419', NULL, 'MELI MERLINA', NULL, 'JL. KUBANG - PANYUSUHAN KM 5 KP. PASIR ARTA RT 07 RW 01', '2004-06-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1420, '001420', NULL, 'AHMAD RAZALI HAKIM', NULL, 'CIKIRAY RT 04 RW 08 KECAMATAN CISAAT KABUPATEN SUKABUMI', '2001-08-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1421, '001421', NULL, 'ALIFA CHINTIA ZAHRA', NULL, 'MUARA ENIM', '2002-08-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1422, '001422', NULL, 'FARIZA NUR FADLILAH', NULL, 'GG.H.SUKARI NO.11 RT 006 RW 001 SUKARAJA CICENDO KOTA BANDUNG JAWA BARAT', '2013-05-02', NULL, NULL, NULL, 0, 0, '4', '3273064205130001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1423, '001423', NULL, 'MAMAN CHATAMALLAH', NULL, 'KOMP. PERUM UNISBA NO.167 RT 004 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1971-05-07', NULL, NULL, NULL, 0, 0, '4', '3204060705710001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1424, '001424', NULL, 'SALSABIILA ISKANDAR PUTRI', NULL, 'KOMPLEK BUMI ASRI BLOK G NO. 196 MEDAN', '1998-12-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1425, '001425', NULL, 'MUHAMAD AKBAR RAMADHAN', NULL, 'JALAN BATU GEDE RT 01 RW 07', '2000-12-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1426, '001426', NULL, 'MOCHAMAD FARREL AZKA', NULL, 'KP. CIRATEUN PENTAS RT 001 RW 013 WANGUNSARI LEMBANG BANDUNG BARAT JAWA BARAT', '2015-12-31', NULL, NULL, NULL, 0, 0, '4', '3217013112150005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1427, '001427', NULL, 'DHEKANEGARA', NULL, 'BENDUNGAN HILIR XVI RT 9 RW 1 BENDUNGAN HILIR TANAH ABANG KOTA ADM. JAKARTA PUSAT DKI JAKARTA', '1994-09-09', NULL, NULL, NULL, 0, 0, '4', '3171070909940005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1428, '001428', NULL, 'EVI MUTMAINAH', NULL, 'PURWAKARTA', '2003-01-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1429, '001429', NULL, 'IVANKA SALSABILLA NURHADI', NULL, 'JL. UNISBA XI NO. 248 RT 04 RW 12', '2001-05-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1430, '001430', NULL, 'ORYZA SATIVA', NULL, 'KECAMATAN SUPADE SUKABUMI', '2003-09-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1431, '001431', NULL, 'HANISA NEZLA HENDIYANI', NULL, NULL, '2001-04-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1432, '001432', NULL, 'CHAERUNISA AZZAHRA', NULL, 'KABUPATEN SINTANG', '2001-01-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1433, '001433', NULL, 'REVINIA AINNUR ZAHRA', NULL, 'CIBURIAL RT 01 RW 03 NO. 10 DESA CIBOGO', '2001-03-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1434, '001434', NULL, 'DIDIS DWIPUTRI SUNDARA', NULL, 'JALAN PAGAR BETIS NO. 48 RT 01 RW 02 SUMEDANG', '2002-02-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1435, '001435', NULL, 'VENI NOVALSA R', NULL, 'KP. MEKARSARI CIANJUR', '2001-11-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1436, '001436', NULL, 'NAILA ANJANI', NULL, 'VILLA MELATI MAS U-5', '2004-02-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1437, '001437', NULL, 'MUHAMMAD TSANI SATRYO', NULL, 'KOMP. UNISBA 10 NO.166 / 45 RT 4 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2002-10-09', NULL, NULL, NULL, 0, 0, '4', '3204060910020008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1438, '001438', NULL, 'NENI SRI IMANIYATI', NULL, 'JL.PASIRLAYUNG TIMUR II NO.B-29 RT 3 RW 2 PASIRLAYUNG CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1962-03-12', NULL, NULL, NULL, 0, 0, '4', '3273025203620001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1439, '001439', NULL, 'ISHAK RONALD MURIB', NULL, 'DEPLAT TANJUNG RIA RT 003 RW 004 TANJUNG RIA JAYAPURA UTARA KOTA JAYAPURA PAPUA', '2001-08-11', NULL, NULL, NULL, 0, 0, '4', '9171011108010004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1440, '001440', NULL, 'RAISHA NETAMARSA', NULL, 'DESA CIJAMBER', '2000-05-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1441, '001441', NULL, 'AMELIA SRI INDRAYANI', NULL, 'JL. GEMPOL, KOTA BANDUNG', '2001-10-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1442, '001442', NULL, 'SITI AZZAHRO', NULL, 'KARANGDAWA', '2000-07-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1443, '001443', NULL, 'AGUS ABDUL ROHMAN', NULL, 'CIANJUR', '2002-08-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1444, '001444', NULL, 'RAISA AHMAD NAZHIF', NULL, 'DUSUN KALER DESA PASAYANGAN RT 08 RW 03', '2004-11-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1445, '001445', NULL, 'MUHAMMAD NAUFAL RIZKY', NULL, 'KP. SUKAHAJI RT 1 RW 27 CIMEKAR CILEUNYI BANDUNG JAWA BARAT', '2001-11-12', NULL, NULL, NULL, 0, 0, '4', '3204051211010003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1446, '001446', NULL, 'NASYWA ATALIE SALWA', NULL, NULL, '2004-10-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1447, '001447', NULL, 'TEGUH MAULANA', NULL, 'CIANJUR', '2001-08-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1448, '001448', NULL, 'YAN ARMI', NULL, 'KOMP.UNISBA  NO.284 RT 002 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1970-01-13', NULL, NULL, NULL, 0, 0, '4', '3204065301700001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1449, '001449', NULL, 'ADVENTININGSIH', NULL, 'KOMP. UNISBA V. 89 RT 002 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1964-07-06', NULL, NULL, NULL, 0, 0, '4', '3204064607640003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1450, '001450', NULL, 'FILIANI RETNO NOOR AISYI', NULL, 'KOMP. UNISBA V. 89 RT 2 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1999-03-12', NULL, NULL, NULL, 0, 0, '4', '3204065203990002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1451, '001451', NULL, 'FITRIA SARASWATI GURNITA', NULL, 'JL. OTISTA KMP BABAKAN LOA BLOK 257 KABUPATEN GARUT', '1997-11-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1452, '001452', NULL, 'HAURA SYABIHAH', NULL, 'KP. BARU RT 01 RW 04 DESA SINDANGLAYA KECAMATAN CIPANAS', '2003-09-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1453, '001453', NULL, 'SOBARIATY AISYAH', NULL, 'JL. PRAPATAN KRSM', '2001-11-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1454, '001454', NULL, 'CHIKA AULIA PUTRI', NULL, 'JL. TERUSAN PEMBANGUNAN NO. 1 KOMPLEK ASRAMA PUTRA PPI TAROGONG RT 01 RW 04', '2004-06-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1455, '001455', NULL, 'SILMI FATUHIYYAH AR', NULL, 'KABUPATEN GARUT', '2001-06-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1456, '001456', NULL, 'KEHARA AZKAYRA NUGRAHA', NULL, 'KLAMPOK RT 1 RW 14 KLAMPOK PURWOREJA KLAMPOK BANJARNEGARA JAWA TENGAH', '2017-09-22', NULL, NULL, NULL, 0, 0, '4', '3304026209170002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1457, '001457', NULL, 'ADELIA OKTASYANDRA Z', NULL, 'KOMPLEK SUKASARI GANG MERPATI III NO. 9 RT 02 RW 02', '2002-10-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1458, '001458', NULL, 'WIDYA MAHARANI', NULL, 'DSN. PARIGI RT 01 RW 03 KECAMATAN PARIGI KAB. PANGANDARAN', '2000-08-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1459, '001459', NULL, 'HESI KOSDIANA', NULL, 'BANTEN', '2001-03-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1460, '001460', NULL, 'SILVA TRIANITA AZAHRA', NULL, 'BOJONG KACOR', '2003-01-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1461, '001461', NULL, 'SEVIA SRI RAHAYU', NULL, 'BATARUJEG', '2002-09-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1462, '001462', NULL, 'ZAKIA NORMA YUNITA', NULL, 'PERUMAHAN CITALANG INDAH BLOK J NO. 14', '2001-09-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1463, '001463', NULL, 'MAMAN SOMANTRI', NULL, 'JL.PELESIRAN NO.136/56 RT 4 RW 6 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '1956-08-20', NULL, NULL, NULL, 0, 0, '4', '3273022008560001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1464, '001464', NULL, 'NANDA REGITA RACHMAN', NULL, 'UJUNG BERUNG INDAH JL. SEGAR I D2', '2005-08-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1465, '001465', NULL, 'MAY NAILA ZAHRA', NULL, 'JL. GUNUNG LATUK NO. 21 BSD', '2004-05-10', NULL, NULL, NULL, 0, 0, '4', '6474023005040003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1466, '001466', NULL, 'SALMAYANI', NULL, 'JL.KOMPLEK PELAJAR NO.65 RT 009 RW 002 HILIR SEPER DUSUN SELATAN BARITO SELATAN KALIMANTAN TENGAH', '1980-09-09', NULL, NULL, NULL, 0, 0, '4', '6204064909800002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1467, '001467', NULL, 'NIA WIDIANENGSIH', NULL, 'JL. SAAR MUTIARA RT 04 RW 06 DESA KARANG TANJUNG', '2002-12-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1468, '001468', NULL, 'ALYA PUTRI', NULL, 'BOJONG HERANG', '2004-07-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1469, '001469', NULL, 'SYIFA RAHMAWATI LESTARI', NULL, 'BTN NARIMBANG INDAH GANG MASJID 2', '2002-03-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1470, '001470', NULL, 'YASIN NUR MUHAMMAD', NULL, 'KP CIPADANG KALER NO.36 RT 001 RW 004 BANGBAYANG GEKBRONG CIANJUR JAWA BARAT', '2021-01-24', NULL, NULL, NULL, 0, 0, '4', '3203272401210002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1471, '001471', NULL, 'IWAN RISTIAWAN', NULL, 'KP.MUNDEL RT 4 RW 3 SOLOKANJERUK SOLOKANJERUK BANDUNG JAWA BARAT', '1974-12-15', NULL, NULL, NULL, 0, 0, '4', '3204341512740004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1472, '001472', NULL, 'CHICHA NURSAGITA', NULL, 'JL. CIAWITALI RT 002 RW 009 CITEUREUP CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1995-11-21', NULL, NULL, NULL, 0, 0, '4', '3277036111950018', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1473, '001473', NULL, 'HARRY AZHAR FAUZI', NULL, 'KOMP UNISBA JL UNISBA VIII NO. 160 RT 3 RW 12 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1991-07-31', NULL, NULL, NULL, 0, 0, '4', '3204063107910001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1474, '001474', NULL, 'M.ROJI ISKANDAR, DRS.MH', NULL, 'JL.SARI INDAH VI NO.1 RT 7 RW 12 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1955-03-12', NULL, NULL, NULL, 0, 0, '4', '3273161203550001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1475, '001475', NULL, 'YUCKY ARDIANSYAH', NULL, 'KP SEKEAWI RT 3 RW 3 SUKAMENAK MARGAHAYU BANDUNG JAWA BARAT', '1990-07-17', NULL, NULL, NULL, 0, 0, '4', '3204091707900003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1476, '001476', NULL, 'ATIYAH KIRANA ROFIDAH', NULL, 'DUSUN JATISARI RT 06 RW 01 DESA JATIROKE', '2003-07-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1477, '001477', NULL, 'YUDHA DWI NUGRAHA', NULL, 'KLAMPOK RT 1 RW 14 KLAMPOK PURWOREJA KLAMPOK BANJARNEGARA JAWA TENGAH', '1989-06-26', NULL, NULL, NULL, 0, 0, '4', '3304022606890003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1478, '001478', NULL, 'ADINDA NABILA DIVA', NULL, 'JL. KARANG ASIH NO. 195/151A RT 02 RW 13', '2002-06-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1479, '001479', NULL, 'VINA AZZAHRA SITI NUR', NULL, 'JL. AHMAD YANI NO. 8 BATIN TIKAL KOTA PANGKAL PINANG', '2001-08-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1480, '001480', NULL, 'NAFISA ALIYAH AZIZAH', NULL, 'JL. KOMUD SUPADIO NO. 102/72 RT 02 RW 06', '2002-04-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1481, '001481', NULL, 'FARHAN FAUZAN', NULL, 'KAMPUNG BOJONG REUNGAS RT 02 RW 06 KABUPATEN BANDUNG', '2001-05-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1482, '001482', NULL, 'AMANDA FADHILA', NULL, 'DUSUN KUBU RT - RW - MATANG SAGOE PEUSANGAN BIREUEN ACEH', '2002-11-22', NULL, NULL, NULL, 0, 0, '4', '1111106211020003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1483, '001483', NULL, 'FITRIANI AMELIA', NULL, 'JL DAGO POJOK NO.24/161-C RT 6 RW 5 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2005-11-21', NULL, NULL, NULL, 0, 0, '4', '3273022111050010', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1484, '001484', NULL, 'AMINUDDIN IRFANI', NULL, 'KOPO PERMAI  III  BLOK  35  AX  NO. 4-5 RT 002 RW 012 SUKAMENAK MARGAHAYU BANDUNG JAWA BARAT', '1960-10-14', NULL, NULL, NULL, 0, 0, '4', '3204091410600001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1485, '001485', NULL, 'ANGGI NUR RAKHMAT', NULL, 'KP. SINDANG SARI RT 4 RW 3 CIGUGUR TENGAH CIMAHI TENGAH KOTA CIMAHI JAWA BARAT', '1998-08-10', NULL, NULL, NULL, 0, 0, '4', '3277021008980018', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1486, '001486', NULL, 'NABILA SABRINA PUTRI', NULL, 'KAVLING LEUWI DULANG BLOK B NO. 12', '2002-08-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1487, '001487', NULL, 'BILLI NUGRAHA', NULL, 'DUSUN II, JL. DESA PRAJAWINANGUN WETAN', '1999-04-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1488, '001488', NULL, 'ANASTASIA ENDANG PURWATI', NULL, 'JL. GEMANI NO. 13 A RT 4 RW 4 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '1977-02-18', NULL, NULL, NULL, 0, 0, '4', '3374135802770002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1489, '001489', NULL, 'LUHUT PARNINGOTAN', NULL, 'JL. GEMANI NO. 13 A RT 4 RW 4 CISARANTEN KULON ARCAMANIK KOTA BANDUNG JAWA BARAT', '1976-02-29', NULL, NULL, NULL, 0, 0, '4', '3374132902760004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1490, '001490', NULL, 'NUNI LESTARI', NULL, 'PERUMAHAN ABDI NEGARA 1 NO. 244', '2002-07-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1491, '001491', NULL, 'DEDI SAPUTRA', NULL, 'JL. TITIMPLIK DALAM RT 08', '1999-06-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1492, '001492', NULL, 'MUHAMMAD REZKY OLLONG ', NULL, NULL, '1999-04-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1493, '001493', NULL, 'YORIZAL ANUGRAH SETIAWAN', NULL, 'JL JATI ARUM F4 NO 14 RT 001 RW 015 JATIENDAH CILENGKRANG BANDUNG JAWA BARAT', '1989-09-06', NULL, NULL, NULL, 0, 0, '4', '3273220609890006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1494, '001494', NULL, 'GHIFARI AYUNDA CHAULA', NULL, 'KAVLING KARTINI NO.03 RT 005 RW 019 PADASUKA CIMAHI TENGAH KOTA CIMAHI JAWA BARAT', '1995-05-07', NULL, NULL, NULL, 0, 0, '4', '3209264705950006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1495, '001495', NULL, 'MAQFIRA TARAJUDIN', NULL, 'MANDAONG', '2003-11-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1496, '001496', NULL, 'LA ODE RIZKI', NULL, 'DESA FOGI RT 07 RW 04', '2002-01-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1497, '001497', NULL, 'ADRIAN HARTANTO', NULL, 'KP CIPANAWAR NO  57 RT 2 RW 9 CIPAGERAN CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1996-01-19', NULL, NULL, NULL, 0, 0, '4', '3277031901960016', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1498, '001498', NULL, 'SITI KURNIA', NULL, 'JL.KAREES SAPURAN NO.7 RT 001 RW 004 SAMOJA BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '1932-12-31', NULL, NULL, NULL, 0, 0, '4', '3273127112320004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1499, '001499', NULL, 'RESTU NOOR HAFITHSA', NULL, 'SUKAKARYA RT 7 RW 12 CICAHEUM KIARACONDONG KOTA BANDUNG JAWA BARAT', '1994-04-26', NULL, NULL, NULL, 0, 0, '4', '3204066604940001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1500, '001500', NULL, 'MUHAMMAD REYHAN ZELVIAN', NULL, 'JL.BARUNAGRI NO.78 RT 1 RW 11 SUKAJAYA LEMBANG BANDUNG BARAT JAWA BARAT', '2001-11-07', NULL, NULL, NULL, 0, 0, '4', '3217010711010004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1501, '001501', NULL, 'INDRI AZQIYA RACHMAWATI', NULL, 'CICANAR', '2002-01-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1502, '001502', NULL, 'CASENDA', NULL, 'JL. DIRGANTARA V NO.3 RT 7 RW 5 GEMPOL SARI BANDUNG KULON KOTA BANDUNG JAWA BARAT', '1992-09-15', NULL, NULL, NULL, 0, 0, '4', '3273095509920001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1503, '001503', NULL, 'TAMARA HERLINDA', NULL, 'JL.TRUNOJOYO NO.16 RT 1 RW 2 CITARUM BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1959-10-07', NULL, NULL, NULL, 0, 0, '4', '3273094710590001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1504, '001504', NULL, 'SITI MIFTAHUL JANNAH', NULL, 'JL. BAGUSRANGIN NO. 8', '1988-05-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1505, '001505', NULL, 'LELYWATI IDHAM', NULL, 'JL.KANAYAKAN BLK D-27 RT 002 RW 008 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1947-11-07', NULL, NULL, NULL, 0, 0, '4', '3273024711470001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1506, '001506', NULL, 'SUHANA', NULL, 'JL. UNISBA XIII NO.274 RT 005 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '1970-07-03', NULL, NULL, NULL, 0, 0, '4', '3204060307700009', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1507, '001507', NULL, 'ELZA DINDA PUTRI', NULL, 'PASAR MINGGU RT 07 RW 10', '2002-06-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1508, '001508', NULL, 'ICEU SINTIA', NULL, 'PANGANDARAN', '2001-07-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1509, '001509', NULL, 'KARDIMAN', NULL, 'PASIR LUHUR. RT 005 RW 010 PADASUKA CIMENYAN BANDUNG JAWA BARAT', '1975-06-11', NULL, NULL, NULL, 0, 0, '4', '3204061106750004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1510, '001510', NULL, 'SYAMSIFA RACHMAN', NULL, 'KOPO SAYATI', '2004-05-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1511, '001511', NULL, 'FITRI WAHYUNI', NULL, 'PADANJAKAYA', '2003-11-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1512, '001512', NULL, 'GINA PUSPITASARI ROCHMAN', NULL, 'JL. BINA BAKTI 36 KOMP. BUCIPER RT 4 RW 16 CITEUREUP CIMAHI UTARA KOTA CIMAHI JAWA BARAT', '1991-05-23', NULL, NULL, NULL, 0, 0, '4', '3277036305910011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1513, '001513', NULL, 'YUNITA PUSPITA DEWI', NULL, 'JL.PELESIRAN NO.103/56 RT 002 RW 006 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '1984-06-13', NULL, NULL, NULL, 0, 0, '4', '3273025306840004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1514, '001514', NULL, 'FANNY MUHAMMAD PIRDAN', NULL, 'JL. AH. NASUTION NO. 29C', '2002-05-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1515, '001515', NULL, 'KHAIRUNNISA BURHANUDIN', NULL, 'KP. BLOK RINGGIT RT 01 RW 02 RUMAH AKANG LAPANG SUNDULAN', '2003-08-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1516, '001516', NULL, 'SALSABILA SYIFA', NULL, 'KOMPLEK UNISBA RAYA NO. 28', '2001-05-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1517, '001517', NULL, 'MARCELLA AZALIA M', NULL, 'GRIYA PRIMA ASRI', '2003-02-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1518, '001518', NULL, 'NUR MARLINA', NULL, 'JL.PAPANGGUNGAN NO.90 RT 5 RW 9 KEBON KANGKUNG KIARACONDONG KOTA BANDUNG JAWA BARAT', '1976-06-12', NULL, NULL, NULL, 0, 0, '4', '3273165206760016', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1519, '001519', NULL, 'SAFRINA PRASASTI', NULL, 'JL. DALEM LUMAJU NO. 37 RT 06 RW 02 MAJA KABUPATEN MAJALENGKA', '1999-05-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1520, '001520', NULL, 'SEPTIANI MELAWATI', NULL, 'JL. KOPO GG. BABAKAN ASIH', '2003-03-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1521, '001521', NULL, 'TENGKU RISKA AS SHAADAH', NULL, 'TAMAN KURNIA DJAYA CLUSTER ELANG 3 NO. 3', '1997-11-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1522, '001522', NULL, 'JALALUDDIN SALAM', NULL, 'GANG ANGGREK III DESA SETIAMEKAR NO. 56 KABUPATEN BEKASI', '1999-08-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1523, '001523', NULL, 'FAHIR RAUDY', NULL, 'JL. SENTOT ALIBASHA LRG. MASJID TAQWA, JAMBI', '2001-01-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1524, '001524', NULL, 'DINDA SEFIANA', NULL, 'KOMPLEK PERMATA BIRU BLOK C NO. 28 RT 03 RW 19', '2001-09-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1525, '001525', NULL, 'AGISTI CAHYA MAHARANI', NULL, 'JL. MOCH. TOHA GANG BABAKAN CISEUREUH TIMUR', '2002-06-23', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1526, '001526', NULL, 'SYAIRA FIZI', NULL, NULL, '2010-05-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1527, '001527', NULL, 'SELVIA MELATI', NULL, 'JL.TAMAN SARI NO.120-A/56 RT 001 RW 006 LEBAK SILIWANGI COBLONG KOTA BANDUNG JAWA BARAT', '1982-09-27', NULL, NULL, NULL, 0, 0, '4', '3273026709820003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1528, '001528', NULL, 'SOFIA ALAFIDA AYUNIKUSUMA', NULL, 'SUKOLILO RT 002 RW 007 NGAWEN NGAWEN BLORA JAWA TENGAH', '2003-06-09', NULL, NULL, NULL, 0, 0, '4', '3316124906030002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1529, '001529', NULL, 'LISA AMALIA QUR\'ANY', NULL, 'JL. PERINDUSTRIAN 2, PALEMBANG', '2002-11-02', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1530, '001530', NULL, 'AMELIA APRILIANTI', NULL, 'DSN. DANGDEUR DESA MEKARGALIH RT 02 RW 11', '2004-04-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1531, '001531', NULL, 'MUHAMMAD SHIDQII MUFID', NULL, 'JL. UNISBA RAYA NO.56 RT 002 RW 012 MANDALAMEKAR CIMENYAN BANDUNG JAWA BARAT', '2004-05-25', NULL, NULL, NULL, 0, 0, '4', '3204062505040003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1532, '001532', NULL, 'FIRDA NURFARIDA', NULL, 'KP. CILAKU BOJONG SIRNA DESA SUKASARI CIANJUR', '2001-09-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1533, '001533', NULL, 'SHINTA PRIWARDANI', NULL, 'KOMPLEK SETIABUDI REGENCY WING 5 A/6 BANDUNG', '2000-12-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1534, '001534', NULL, 'AYU NOVITA SARI', NULL, 'KOMPLEK CIGADUNG MANDIRI RT 02 RW 10', '2000-11-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1535, '001535', NULL, 'ZALFA NESYA SALSABILA', NULL, 'PERUMNAS BUMI TELUK JAMBE BLOK X NO. 315', '2001-03-31', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1536, '001536', NULL, 'SALMA ANGGUN CANTIKA', NULL, 'KP. LENGKONG GUDANG RT 04 RW 01', '2003-07-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1537, '001537', NULL, 'FITRI ANJANI', NULL, 'KABUPATEN SUBANG', '2002-01-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1538, '001538', NULL, 'ADYA SAHIRA SHYLANI', NULL, 'JL. SUMBAWA BANDUNG', '2003-03-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1539, '001539', NULL, 'DINA OKTAVIANI', NULL, 'CIKAJANG', '2002-10-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1540, '001540', NULL, 'NABILA YASMIN R', NULL, 'BATUNUNGGAL', '2001-11-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1541, '001541', NULL, 'KRISNA BAYU TRIADI', NULL, 'RUMAH PANYILEUKAN CLUSTER MUTIARA 1 NO. 12 RT 04 RW 12', '2002-07-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1542, '001542', NULL, 'NUNI SHILAMI', NULL, 'PERUMAHAN BUMI KENCANA BLOK 5', '2002-10-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1543, '001543', NULL, 'DINDA SEKAR AYU', NULL, 'JALAN SMPN 2 BALEENDAH RT 07 RW 03', '2002-11-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1544, '001544', NULL, 'NELDA CITRA MAHKOTA', NULL, 'BANTEN', '2002-11-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1545, '001545', NULL, 'ZAIDAN HAZA ZUFARIQ', NULL, 'JL. KOTA BUMI III RT 8 RW 3 GAJAH MADA RANGKUI KOTA PANGKAL PINANG KEPULAUAN BANGKA BELITUNG', '2001-11-12', NULL, NULL, NULL, 0, 0, '4', '1971041211010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1546, '001546', NULL, 'ADISTY MUTIA KHAERUNNISA', NULL, 'KP. KERTASARI RT 02 RW 02 GARUT', '2002-09-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1547, '001547', NULL, 'RIKA', NULL, 'JL. MOH. TOHA', '1981-02-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1548, '001548', NULL, 'FITRIA RAHMA AZAHRA', NULL, 'KOMPLEK BAPELTAN JL. MOCH. ALI KABUPATEN CIANJUR', '2002-04-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1549, '001549', NULL, 'HAIFA NAZA VENITA', NULL, 'JL. CIPAKU NO. 85 RT 01 RW 05 KABUPATEN BANDUNG', '2002-05-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1550, '001550', NULL, 'TSANIA NURIZKA LARASATI', NULL, 'JL. KH. KHOER AFIANDI (LAWANG CONDONG) RT 02 RW 01', '2002-08-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1551, '001551', NULL, 'CINTA RAFIE ATAULLAH', NULL, 'PILANG SARI ENDAH BLOK C35', '2003-09-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1552, '001552', NULL, 'ZAYYAN ZAKIYYAH', NULL, 'KOMPLEK TAMAN MELATI E2/40 RT 04 RW 14', '2002-05-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1553, '001553', NULL, 'FADHILA ALTARANS', NULL, 'RT 04 RW 02 KELURAHAN GURABASI KECAMATAN TIDORE', '2000-11-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1554, '001554', NULL, 'NADIYA DWI PUSPITA', NULL, 'KOMPLEK PERMATA BIRU BLOK W NO. 128', '2000-11-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1555, '001555', NULL, 'SEKAR HANIFA FITRI', NULL, 'BATU BALANG', '2001-08-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1556, '001556', NULL, 'TIKA MUTIARA', NULL, 'JL. LINGGAWASTU NO. 295/25 RT 007 RW 016 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1994-08-05', NULL, NULL, NULL, 0, 0, '4', '3273094508940004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1557, '001557', NULL, 'DINDA DWI AZZAHRA', NULL, 'KP. TEGAL LEGOK RT 11 RW 03 DESA BUNIWANGI', '2003-05-30', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1558, '001558', NULL, 'TANYA FATMA HIDAYAH', NULL, 'KP. LAPANG RT 04 RW 02 CIPATUJAH', '2001-03-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1559, '001559', NULL, 'NAZWA MELIANA PUTRI', NULL, NULL, '2004-01-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1560, '001560', NULL, 'MOHAMMAD AL HADID F', NULL, 'JL. NGAMPRAH BLOK PJKA RT 01 RW 04', '2002-02-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1561, '001561', NULL, 'SALMA MAHARANI PRATAMA', NULL, 'BENTENG TENGAH NO. 52 RT 09 RW 02', '2004-03-27', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1562, '001562', NULL, 'HISAANAH KHOIRUNNISAA RIYANTON', NULL, 'KOMPLEK GRIYA BANDUNG INDAH BLOK A1 NO. 14', '2001-01-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1563, '001563', NULL, 'IBRAHIM IZA NUR HAQ', NULL, 'PURWOKERTO', '2004-02-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1564, '001564', NULL, 'ANGELITA PERMATASARI', NULL, 'JL. SOFWAN HARIS 4', '2003-11-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1565, '001565', NULL, 'SARENA CHENTIA WIDIAPUTRI', NULL, 'JL. PANTAI INDAH RT 2 RW 4 KAMPUNG BARU TANJUNG PINANG BARAT KOTA TANJUNG PINANG KEPULAUAN RIAU', '2003-09-20', NULL, NULL, NULL, 0, 0, '4', '2172016009030003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1566, '001566', NULL, 'GHIN GHIN ANUGRAH', NULL, 'KAJENGKANG RT 02 RW 10 LICIN, CIMALAKA, SUMEDANG', '2001-04-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1567, '001567', NULL, 'ROBERTO WAHAB', NULL, NULL, '2001-12-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1568, '001568', NULL, 'SALMA SALSABILA ', NULL, 'PUTERACO GADING TIMUR BLOK C6 KABUPATEN BANDUNG', '2000-07-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1569, '001569', NULL, 'SHAFA ARIELLA', NULL, 'MARGAWANGI V NO. 79A', '2002-03-19', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1570, '001570', NULL, 'SHIFA AULIA RIZKY', NULL, 'BABAKAN SARI II', '2002-11-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1571, '001571', NULL, 'QUENA ALIFA', NULL, 'MUSTIKA HEGAR REGENCY', '2000-10-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1572, '001572', NULL, 'JIHAAN ADILAH MOCHTAR', NULL, 'PERUMAHAN PUTRACO BLOK D1 NO. 21-22', '2001-07-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1573, '001573', NULL, 'SALSABILA AULIA PUTRI', NULL, 'KOMPLEK TAMANSARI BUKIT BANDUNG', '2000-07-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1574, '001574', NULL, 'M AZHARI HAKIM', NULL, 'KABUPATEN CIANJUR', '2002-07-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1575, '001575', NULL, 'SYAVIRA MAHARANI KISWANDA', NULL, 'JL. PAYO DURIAN 2 NO. 21A 58/01 SUKO KENTEN', '2002-10-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1576, '001576', NULL, 'EKO SUBIANTORO', NULL, 'JL SUPLIER II NO 123 RT 010 RW 005 RANCAEKEK KENCANA RANCAEKEK BANDUNG JAWA BARAT', '1966-10-14', NULL, NULL, NULL, 0, 0, '4', '3204281410660006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1577, '001577', NULL, 'NAILUL MUNA ARDLIAH', NULL, 'KP. CIBORUWONG RT 04 RW 09 DESA NAGREG', '2002-03-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1578, '001578', NULL, 'ADENA PUTRI CHARISA', NULL, 'KOTA BANDUNG', '2003-08-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1579, '001579', NULL, 'HASBIYA AMATULLAH A', NULL, 'LASWI KABUPATEN BANDUNG', '2001-03-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1580, '001580', NULL, 'MUHAMMAD SAKHA ARKHA NATHA PRAKASA', NULL, 'JL.DAGO BIRU RT 003 RW 004 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2018-09-11', NULL, NULL, NULL, 0, 0, '4', '3273021109180001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1581, '001581', NULL, 'RITA ROSITA', NULL, 'JL.DAGO BIRU RT 003 RW 004 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '1981-04-12', NULL, NULL, NULL, 0, 0, '4', '3273025204810001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1582, '001582', NULL, 'SANDRINA DEWINTA SAPUTRI PRATAMA', NULL, 'JL.DAGO BIRU RT 003 RW 004 DAGO COBLONG KOTA BANDUNG JAWA BARAT', '2002-06-27', NULL, NULL, NULL, 0, 0, '4', '3273026706020001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1583, '001583', NULL, 'DEVI SOVINA', NULL, 'MAJALENGKA', '2002-08-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1584, '001584', NULL, 'SAHARANI NURUL ARIPIN', NULL, 'BATU RENGAT CIGONDEWAH KALER', '2002-08-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1585, '001585', NULL, 'INTAN ASYIFA ZULQARNAIN', NULL, 'PERUMAHAN BUKIT KENCANA RESIDENCE BLOK N10 NO. 10 RT 38 RW 10', '2003-09-29', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1586, '001586', NULL, 'HALIMAH', NULL, 'JL.TAMANSARI BAWAH NO.17/59 RT 001 RW 020 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1936-04-21', NULL, NULL, NULL, 0, 0, '4', '3273096104360001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1587, '001587', NULL, 'RIDA NABILA', NULL, 'GELAM CIPEDANG RT 01 RW 14 KABUPATEN CIAMIS', '2000-10-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1588, '001588', NULL, 'KINGKIN', NULL, 'VILLA ARCAMANIK TOWNHOUSE KAV 8 JL.PRIMA ASRI RT 1 RW 3 CISARANTEN ENDAH ARCAMANIK KOTA BANDUNG JAWA BARAT', '2007-01-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1589, '001589', NULL, 'EKA KURNIAWATI', NULL, 'JL. MARGALUYU NO. 44 RT 1 RW 2 CIMAHI CIMAHI TENGAH KOTA CIMAHI JAWA BARAT', '1993-01-08', NULL, NULL, NULL, 0, 0, '4', '3277024801930008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1590, '001590', NULL, 'HERMAWAN', NULL, 'BBK SUMEDANG RT 004 RW 015 BABAKAN SURABAYA KIARACONDONG KOTA BANDUNG JAWA BARAT', '1988-01-21', NULL, NULL, NULL, 0, 0, '4', '3273302101880001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1591, '001591', NULL, 'MYSHA ZHAFIRAH DHARMAWAN PUTRI', NULL, 'PERUM NUANSA VALLEY REGENCY BLOK B NO. 17 RT 002 RW 002 CIKADUT CIMENYAN BANDUNG JAWA BARAT', '2020-11-14', NULL, NULL, NULL, 0, 0, '4', '3204065411200002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1592, '001592', NULL, 'ANNISA SANDIRA FADHILAH', NULL, 'KP. BABAKAN CURUG RT 02 RW 06 KABUPATEN CIANJUR', '2002-06-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1593, '001593', NULL, 'MUHAMMAD MUFTI SYAHRIZAL', NULL, 'JL. NEGLASARI III NO. 2 RT 03 RW 08', '2001-07-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1594, '001594', NULL, 'MUHAMMAD FIRDAUS', NULL, 'KP. KRESEK RT 02 RW 08 DESA PIAWA BURUNG TANGERANG', '2001-09-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1595, '001595', NULL, 'NABILA SYAHWA AQILA', NULL, 'JL. ANDI LATANRATU, BTN BULAN REGENG BLOK H9', '2002-06-21', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1596, '001596', NULL, 'MILA KARMELIA', NULL, 'JL. SALAWATI NO. 177 PASAPEN 2 RT 5 RW 4 KUNINGAN', '2001-03-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1597, '001597', NULL, 'SURYATI', NULL, 'JL.MEKAR SARI NO.39 RT 004 RW 013 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1975-08-18', NULL, NULL, NULL, 0, 0, '4', '3273165808750005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1598, '001598', NULL, 'FERA SHIVANIE', NULL, 'PERUM CIBARUSAH INDAH BLOK C-2 NO.9 RT 1 RW 8 CIBARUSAH KOTA CIBARUSAH BEKASI JAWA BARAT', '2003-02-14', NULL, NULL, NULL, 0, 0, '4', '3216225402030003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1599, '001599', NULL, 'SALSABILA PUTRI MULYANA', NULL, 'MARGAHAYU RAYA', '2000-05-31', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1600, '001600', NULL, 'ALIN PUTRI FITRIANI SOLIHAH', NULL, 'JL. TITAN NO. 33B LINK. GEREM RAYA RT 2 RW 4', '2002-06-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1601, '001601', NULL, 'WILDAN SHIDIQ', NULL, 'BOGOR RAYA PERMAI BLOK FD.IV NO.32 RT 1 RW 12 CURUG BOGOR BARAT KOTA BOGOR JAWA BARAT', '2002-06-15', NULL, NULL, NULL, 0, 0, '4', '3271041506020006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1602, '001602', NULL, 'R. HERLINA AJENG WELLYANTHI KUSUMAH', NULL, 'JL.KAUM NO.17 RT 3 RW 2 CIMANGANTEN TAROGONG KALER GARUT JAWA BARAT', '2001-04-21', NULL, NULL, NULL, 0, 0, '4', '3205046104010007', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1603, '001603', NULL, 'NURLAELATUL HADAWIYAH', NULL, 'RAWA BOGO 147', '2003-05-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1604, '001604', NULL, 'ANISA PUTRI MAHARANI M', NULL, 'JL. SUKAPURA NO. 64 RT 01 RW 06', '2003-09-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1605, '001605', NULL, 'MARSELLA YULIA', NULL, 'DESA SLATRI NO. 20 RT 4 RW 4 KABUPATEN BREBES', '2001-07-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1606, '001606', NULL, 'NABILAH BILQIS', NULL, NULL, '2002-03-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1607, '001607', NULL, 'EKA PUTRA PARATAMA', NULL, 'KOMPLEK SANGGAR MAS LESTARI BLOK J 81 KABUPATEN BANDUNG', '2001-04-28', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1608, '001608', NULL, 'SARAH SALSABILA IRDIANTI', NULL, 'JL.PRATAMA 10 BLOK.T/12 RT 5 RW 21 BOJONG RAWALUMBU RAWALUMBU KOTA BEKASI JAWA BARAT', '2001-07-29', NULL, NULL, NULL, 0, 0, '4', '3275056907010011', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1609, '001609', NULL, 'NURMALA DEWI HENRAWAN', NULL, 'JL. TANJUNG II NO. 2 RT 004 RW 005 TAROK DIPO GUGUAK PANJANG KOTA BUKITTINGGI SUMATERA BARAT', '2003-07-29', NULL, NULL, NULL, 0, 0, '4', '7372026907030013', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1610, '001610', NULL, 'HANIFAH SA\'DIYAH', NULL, 'RANCABELUT NO. 139/8B RT 02 RW 16 PADASUKA', '2002-04-11', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1611, '001611', NULL, 'ATALIA NADIANTI UTAMI', NULL, 'D. AMERTA RESIDENCE E9/18 RT 003 RW 016 LENGKONG BOJONGSOANG BANDUNG JAWA BARAT', '2001-03-03', NULL, NULL, NULL, 0, 0, '4', '3204324303010024', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1612, '001612', NULL, 'RAMDHAN HAMDANI', NULL, 'KP. MEKAR BARU RT 01 RW 22', '2001-12-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1613, '001613', NULL, 'TEGUH RIZAL AURORA', NULL, 'BLOK SENEN RT 004 RW 001 KARANGSAMBUNG KADIPATEN MAJALENGKA JAWA BARAT', '2001-05-03', NULL, NULL, NULL, 0, 0, '4', '3210130305010021', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1614, '001614', NULL, 'ANNISA NUR FITRIANI', NULL, 'ANAREJA RT 001 RW 016 WANAREJA WANAREJA CILACAP JAWA TENGAH', '1999-12-08', NULL, NULL, NULL, 0, 0, '4', '3301154812990003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1615, '001615', NULL, 'SULTAN HUDZAIFAH JIHAN FADHILAH', NULL, 'BLOK KETOS RT 001 RW 001 BANJARAN SUMBERJAYA MAJALENGKA JAWA BARAT', '2000-12-13', NULL, NULL, NULL, 0, 0, '4', '3210171312000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1616, '001616', NULL, 'ASYILA PUTRI WIBOWO', NULL, 'JL. KUD NO. 48 RT 01 RW 05 TANGERANG', '2001-11-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1617, '001617', NULL, 'IIN YUNENGSIH', NULL, 'PURWAKARTA', '2003-12-18', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1618, '001618', NULL, 'MUHAMMAD DAVA NOVIANDHI', NULL, 'JL. MELATI 7 BLOK I7 NO. 7 KOTA CILEGON', '2001-11-03', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1619, '001619', NULL, 'PUTRA MUHAMMAD RIZKY SUGIYANTO', NULL, 'PENDING RT 1 RW 1 PENGKOL, NGUTER, SUKOHARJO', '2004-02-25', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1620, '001620', NULL, 'ADISTY TRITANIA', NULL, 'JL. CEMPAKA RAYA JATI SAMPURNA', '2003-06-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1621, '001621', NULL, 'ANNA AULIA MAHIRA', NULL, 'WISMA HARAPAN KOTA TANGERANG', '2003-07-07', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1622, '001622', NULL, 'DILLA AULIAH BERHED', NULL, 'PURWAKARTA', '2003-12-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1623, '001623', NULL, 'GISYEL GABRIENA PUTRI', NULL, 'KABUPATEN CIANJUR', '2002-08-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1624, '001624', NULL, 'ZIDHAN TRESNA', NULL, 'KP. BABAKAN NARIKASIH RT 02 RW 03 DESA CILAME', '2003-03-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1625, '001625', NULL, 'SADDAM MUSTAR', NULL, 'KP. CIMALATI RT 017 RW 005 CARINGIN GEGERBITUNG SUKABUMI JAWA BARAT', '1997-12-09', NULL, NULL, NULL, 0, 0, '4', '3202400912970003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1626, '001626', NULL, 'AINA LIFT TIANA', NULL, 'BEKASI', '2003-09-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1627, '001627', NULL, 'KAUTSAR UMAR ABDULLAH', NULL, 'KOMPLEK GRIYA ASRI PASIRWANGII BLOK M 11 RT 4 RW 3 PASIRWANGI UJUNGBERUNG KOTA BANDUNG JAWA BARAT', '2022-01-31', NULL, NULL, NULL, 0, 0, '4', '3273260206210006', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1628, '001628', NULL, 'TINI SUPRIHATINI', NULL, 'JL.TAMANSARI ATAS NO.27/59 GG.KARYA LAKSANA RT 003 RW 014 TAMAN SARI BANDUNG WETAN KOTA BANDUNG JAWA BARAT', '1964-09-03', NULL, NULL, NULL, 0, 0, '4', '3273094309640002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1629, '001629', NULL, 'VINA NUR AULIA', NULL, NULL, '2001-08-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1630, '001630', NULL, 'ANITA RETNO FITRIANI', NULL, NULL, '2001-12-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1631, '001631', NULL, 'WANDA PUSPITA SARI', NULL, NULL, '2001-10-16', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1632, '001632', NULL, 'PIPIT NURHAYATI', NULL, 'KP SINDANG KASIH RT 1 RW 8', '2001-12-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1633, '001633', NULL, 'SHIFA NURIYAH AZZAHRA', NULL, 'KP. KAUM NO. 5 RT 2 RW 11 KELURAHAN CIPARIGI', '2000-04-14', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1634, '001634', NULL, 'RHIFA HASNA NISRINA', NULL, 'JL. MENDUT V NO. 63 RT 02 RW 18', '1998-12-20', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1635, '001635', NULL, 'MUHAMMAD RAFFI', NULL, 'JL . MERPATI NO. 10 KAVLING GARUDA 2 RT 4 RW 18 BAROS BAROS KOTA SUKABUMI JAWA BARAT', '2001-03-02', NULL, NULL, NULL, 0, 0, '4', '3272050203010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1636, '001636', NULL, 'MINAR OCTAVIANI', NULL, 'JL.TERUSAN SEKOLAH NO.27 RT 006 RW 001 BABAKAN SARI KIARACONDONG KOTA BANDUNG JAWA BARAT', '1987-10-16', NULL, NULL, NULL, 0, 0, '4', '3208305610870001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1637, '001637', NULL, 'ARMAN MAULANA S', NULL, 'PANGANDARAN', '2001-04-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1638, '001638', NULL, 'JILAN HUSNA TAQIYYAH', NULL, 'SUKABUMI', '2001-08-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1639, '001639', NULL, 'WINARNI', NULL, 'PERUM TANJUNGSARI JL. SAKURA NO. 91 KOTA SUKABUMI', '2001-01-13', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1640, '001640', NULL, 'AISYAH NURUL FITRI', NULL, 'PERUM BUDI AGUNG', '2000-01-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1641, '001641', NULL, 'FITRI NUR FAJRI', NULL, 'CIAMIS', '2000-01-06', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1642, '001642', NULL, 'DESTI DWI MONALIA', NULL, 'SINOM RT 004 RW 013 JATIHANDAP MANDALAJATI KOTA BANDUNG JAWA BARAT', '1991-12-09', NULL, NULL, NULL, 0, 0, '4', '3205044912910004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1643, '001643', NULL, 'USWATUN HASANAH', NULL, 'JL. H. MOH. SALEH', '2001-11-05', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1644, '001644', NULL, 'RIZKY ALIFIAN RAMADHAN', NULL, 'JL. CIMAHI CIBARAJA RT 01 RW 01 NO. 19', '2001-11-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1645, '001645', NULL, 'FILIAL AGUNG SUDRAJAT', NULL, 'CONDONG SARI RT 009 RW 004 SINDANG GARUT WAY LIMA PESAWARAN LAMPUNG', '2004-09-03', NULL, NULL, NULL, 0, 0, '4', '1809040309040001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1646, '001646', NULL, 'MARIA HERMAWATI', NULL, 'KEPA DURI RT 3 RW 8 DURI KEPA KEBON JERUK KOTA ADM. JAKARTA BARAT DKI JAKARTA', '1993-05-13', NULL, NULL, NULL, 0, 0, '4', '3208185305930004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1647, '001647', NULL, 'FEBRIANA FARIDATU A', NULL, 'JL. TAMANSARI', '2002-02-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1648, '001648', NULL, 'M. ROSADI', NULL, 'KP. BABAKAN RT 002 RW 005 BANTARJAYA RANCA BUNGUR BOGOR JAWA BARAT', '1984-09-02', NULL, NULL, NULL, 0, 0, '4', '3201340209840005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1649, '001649', NULL, 'NURUL HUDA FIRDAUS', NULL, 'CALINGCING RT 02 RW 07 SINDANGJAYA, CIANJUR', '2001-12-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1650, '001650', NULL, 'VIA EKA LESTARI', NULL, 'KP. PEUNDEUY', '2003-01-15', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1651, '001651', NULL, 'AMELIA LISTIANTI PUTRI', NULL, 'JL. MAHMUD 168 RT 006 RW 007 RAHAYU MARGAASIH BANDUNG JAWA BARAT', '2004-01-28', NULL, NULL, NULL, 0, 0, '4', '3204106801040002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1652, '001652', NULL, 'ROSA HUWAINA INSANI', NULL, 'KP. BABAKAN GUNUNG RT 23 RW 05 DESA PALASARI', '2002-04-08', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1653, '001653', NULL, 'HILYA JANNATA KAMILIA', NULL, 'DKI JAKARTA', '2004-08-17', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1654, '001654', NULL, 'SAEFUL HIDAYAT', NULL, 'JL. CINTA RATU NO. 38', '2003-05-01', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1655, '001655', NULL, 'DZIKRI MUHAMMAD IRFAN', NULL, 'JL. RSU GANG KARYARASA NO. 8 RT 1 RW 2', '2004-01-26', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1656, '001656', NULL, 'AZKA AFIFA', NULL, 'JL. TAMANSARI ATAS GG. KARYALAKSANA RT 3 RW 14', '2004-03-24', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1657, '001657', NULL, 'FARAH DITA AZHARI', NULL, 'BUKIT PANORAMA INDAH BLOK A9 NO. 13 PURWAKARTA', '2000-08-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1658, '001658', NULL, 'MUHAMMAD ANWAR SIDDIQI', NULL, 'DUSUN CILAKU RT 06 RW 03 SUMEDANG', '2002-04-09', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1659, '001659', NULL, 'JUNAEDI', NULL, 'JL. JEMBATAN KEDANG RT 02 RW 05 TAMBORA', '1999-02-12', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1660, '001660', NULL, 'ASEP AWALUDIN', NULL, 'JL.H.SYAHRONI GG. CENDRAWASIH III NO.24 B RT 003 RW 003 CIKUTRA CIBEUNYING KIDUL KOTA BANDUNG JAWA BARAT', '1980-08-28', NULL, NULL, NULL, 0, 0, '4', '3273142808800005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1661, '001661', NULL, 'AZAHRA LHAERANI', NULL, 'JL. RAYA BARAT NO. 88 RT 3 RW 5', '2001-04-10', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1662, '001662', NULL, 'FARHAN HAFIDZ DZIKRI', NULL, 'KABUPATEN CIANJUR', '2001-05-22', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1663, '001663', NULL, 'NAJWA AQILAH ZAHRA', NULL, 'JL. KANCIL 1 BLOK B NO. 74 CIKARANG BARU', '2002-07-04', NULL, NULL, NULL, 0, 0, '4', NULL, NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1664, '001664', NULL, 'TESSA REGITA SAKTIANI', NULL, 'DUSUN I MONAPA RT 1 RW 1 LAMEKONGGA WUNDULAKO KOLAKA SULAWESI TENGGARA', '2001-01-05', NULL, NULL, NULL, 0, 0, '4', '7401014501010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1665, '001665', NULL, 'MUHAMMAD JORDAN', NULL, 'SARIJADI BLOK 10 NO.143 RT 006 RW 004 SARIJADI SUKASARI KOTA BANDUNG JAWA BARAT', '2000-03-05', NULL, NULL, NULL, 0, 0, '4', '3216200503000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1666, '001666', NULL, 'RAIHAN SAPARIZKI', NULL, 'JL. MAYOR ELANG SUBANDAR NO 24 RT 006 RW 003 NAGARASARI CIPEDES KOTA TASIKMALAYA JAWA BARAT', '2001-05-06', NULL, NULL, NULL, 0, 0, '4', '3278020605010001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1667, '001667', NULL, 'FATHIA SALSABILA FAKHIRA', NULL, 'JL.CICALENGKA RAYA NO.73 RT 002 RW 002 ANTAPANI KIDUL ANTAPANI KOTA BANDUNG JAWA BARAT', '2001-11-12', NULL, NULL, NULL, 0, 0, '4', '3205055211010002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1668, '001668', NULL, 'SILMI HIZBA HUNAFA', NULL, 'DUSUN PASIRPANJANG RT 003 RW 002 KALIMANGGIS MANONJAYA TASIKMALAYA JAWA BARAT', '1999-09-16', NULL, NULL, NULL, 0, 0, '4', '3206225609990005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1669, '001669', NULL, 'SABRINA AYU FITRIA', NULL, 'JL JAKARTA NO 16/B-6 RT 7 RW 9 KACAPIRING BATUNUNGGAL KOTA BANDUNG JAWA BARAT', '2000-12-27', NULL, NULL, NULL, 0, 0, '4', '3273126712000004', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1670, '001670', NULL, 'SALSABILA ROUDOTUL FARIHAH', NULL, 'BLOK JUM\'AT RT 001 RW 006 JATITENGAH JATITUJUH MAJALENGKA JAWA BARAT', '2000-04-08', NULL, NULL, NULL, 0, 0, '4', '3210154804000001', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1671, '001671', NULL, 'PRADIPTO ATYANTO WIBOWO', NULL, 'JL. SKI AIR NO. 1 RT 006 RW 014 SUKAMISKIN ARCAMANIK KOTA BANDUNG JAWA BARAT', '2000-06-28', NULL, NULL, NULL, 0, 0, '4', '3273242806000002', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1672, '001672', NULL, 'QINTANA DIANISSA SUTOMO', NULL, 'PERUM GRIYA KUNINGAN PERMAI RT 001 RW 001 SINDANGAGUNG SINDANGAGUNG KUNINGAN JAWA BARAT', '2000-09-10', NULL, NULL, NULL, 0, 0, '4', '3208105009000003', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1673, '001673', NULL, 'DIAN KURNIAWAN', NULL, 'PERUM KOTA BARU BLOK C3/38 RT 2 RW 12 SUKASARI CILAKU CIANJUR JAWA BARAT', '1997-07-15', NULL, NULL, NULL, 0, 0, '4', '3203041507970008', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1674, '001674', NULL, 'REVAN MUHAMMAD NABALAH', NULL, 'JL.RE.MARTADINATA RT 030 RW 006 ANCARAN KUNINGAN KUNINGAN JAWA BARAT', '2002-08-07', NULL, NULL, NULL, 0, 0, '4', '3208090708020005', NULL, NULL, NULL);
INSERT INTO `pasiens` VALUES (1675, '001675', NULL, 'DIMAS MUHAMMAD FARHAN', NULL, 'JL. MAJAPAHIT RAYA KAV. I RT 1 RW 9 MARGADADI INDRAMAYU INDRAMAYU JAWA BARAT', '2000-04-18', NULL, NULL, NULL, 0, 0, '4', '3212151804000003', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for pekerjaans
-- ----------------------------
DROP TABLE IF EXISTS `pekerjaans`;
CREATE TABLE `pekerjaans`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pekerjaan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pekerjaans
-- ----------------------------
INSERT INTO `pekerjaans` VALUES (1, 'Dosen Unisba', NULL, NULL);
INSERT INTO `pekerjaans` VALUES (2, 'Keluarga Karyawan Unisba', NULL, NULL);
INSERT INTO `pekerjaans` VALUES (3, 'Mahasiswa Unisba', NULL, NULL);
INSERT INTO `pekerjaans` VALUES (4, 'Pensiunan Unisba', NULL, NULL);
INSERT INTO `pekerjaans` VALUES (5, 'Tendik Unisba', NULL, NULL);
INSERT INTO `pekerjaans` VALUES (6, 'Lainnya', NULL, NULL);

-- ----------------------------
-- Table structure for pemeriksaan_gigis
-- ----------------------------
DROP TABLE IF EXISTS `pemeriksaan_gigis`;
CREATE TABLE `pemeriksaan_gigis`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kunjungan_id` bigint(20) UNSIGNED NOT NULL,
  `posisi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hasil_pemeriksaan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pemeriksaan_gigis
-- ----------------------------
INSERT INTO `pemeriksaan_gigis` VALUES (1, 6, 'dewasaAtasKiri3', 'test', '2022-10-20 10:31:22', '2022-10-20 10:31:22');
INSERT INTO `pemeriksaan_gigis` VALUES (2, 6, 'dewasaAtasKiri4', 'percobaan', '2022-10-20 10:32:21', '2022-10-20 10:32:21');
INSERT INTO `pemeriksaan_gigis` VALUES (3, 6, 'dewasaBawahKanan8', 'test', '2022-10-20 10:34:40', '2022-10-20 10:34:40');
INSERT INTO `pemeriksaan_gigis` VALUES (4, 6, 'dewasaBawahKanan7', 'test', '2022-10-20 10:36:59', '2022-10-20 10:36:59');
INSERT INTO `pemeriksaan_gigis` VALUES (5, 6, 'dewasaAtasKiri3', 'test', '2022-10-20 10:40:57', '2022-10-20 10:40:57');
INSERT INTO `pemeriksaan_gigis` VALUES (10, 3, 'dewasaAtasKanan3', 'test', '2022-10-20 16:04:19', '2022-10-20 16:04:19');
INSERT INTO `pemeriksaan_gigis` VALUES (11, 8, 'dewasaAtasKanan3', 'test', '2022-11-28 14:17:34', '2022-11-28 14:17:34');
INSERT INTO `pemeriksaan_gigis` VALUES (12, 9, 'dewasaAtasKiri2', 'test', '2022-11-28 15:43:59', '2022-11-28 15:43:59');
INSERT INTO `pemeriksaan_gigis` VALUES (13, 9, 'dewasaBawahKanan2', 'test2', '2022-11-28 15:51:18', '2022-11-28 15:51:18');
INSERT INTO `pemeriksaan_gigis` VALUES (14, 12, 'dewasaAtasKanan3', 'Lorem ipsum dolor sit amet,', '2022-11-29 09:35:24', '2022-11-29 09:35:24');
INSERT INTO `pemeriksaan_gigis` VALUES (15, 14, 'dewasaAtasKanan4', 'test', '2022-11-29 10:42:35', '2022-11-29 10:42:35');

-- ----------------------------
-- Table structure for permissions
-- ----------------------------
DROP TABLE IF EXISTS `permissions`;
CREATE TABLE `permissions`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `inti` tinyint(1) NULL DEFAULT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `permissions_name_guard_name_unique`(`name`, `guard_name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 75 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of permissions
-- ----------------------------
INSERT INTO `permissions` VALUES (1, 'Permissions_list', 1, 'web', NULL, NULL);
INSERT INTO `permissions` VALUES (2, 'Permissions_create', 1, 'web', NULL, NULL);
INSERT INTO `permissions` VALUES (3, 'Permissions_edit', 1, 'web', '2022-09-19 02:51:20', '2022-09-19 02:51:20');
INSERT INTO `permissions` VALUES (4, 'Permissions_delete', 1, 'web', '2022-09-19 02:51:42', '2022-09-19 02:51:42');
INSERT INTO `permissions` VALUES (5, 'Roles_list', 1, 'web', '2022-09-19 10:36:05', '2022-09-19 11:22:44');
INSERT INTO `permissions` VALUES (6, 'Roles_create', 1, 'web', '2022-09-19 10:37:12', '2022-09-19 11:22:27');
INSERT INTO `permissions` VALUES (7, 'Roles_edit', 1, 'web', '2022-09-19 10:42:06', '2022-09-19 11:22:38');
INSERT INTO `permissions` VALUES (8, 'Roles_delete', 1, 'web', '2022-09-19 11:12:08', '2022-09-19 11:22:33');
INSERT INTO `permissions` VALUES (15, 'Operators_list', 1, 'web', '2022-09-20 15:33:42', '2022-09-20 15:33:42');
INSERT INTO `permissions` VALUES (16, 'Operators_create', 1, 'web', '2022-09-20 15:33:49', '2022-09-20 15:33:49');
INSERT INTO `permissions` VALUES (17, 'Operators_edit', 1, 'web', '2022-09-20 15:33:58', '2022-09-20 15:33:58');
INSERT INTO `permissions` VALUES (18, 'Operators_delete', 1, 'web', '2022-09-20 15:34:06', '2022-09-20 15:34:06');
INSERT INTO `permissions` VALUES (19, 'Menu_list', 1, 'web', '2022-09-20 15:36:35', '2022-09-20 15:36:35');
INSERT INTO `permissions` VALUES (20, 'Menu_create', 1, 'web', '2022-09-20 15:36:41', '2022-09-20 15:36:41');
INSERT INTO `permissions` VALUES (21, 'Menu_edit', 1, 'web', '2022-09-20 15:36:48', '2022-09-20 15:36:48');
INSERT INTO `permissions` VALUES (22, 'Menu_delete', 1, 'web', '2022-09-20 15:36:57', '2022-09-20 15:36:57');
INSERT INTO `permissions` VALUES (23, 'Pendaftaran_list', 0, 'web', '2022-09-29 13:16:55', '2022-09-29 13:16:55');
INSERT INTO `permissions` VALUES (24, 'Pendaftaran_create', 0, 'web', '2022-09-29 13:17:03', '2022-09-29 13:17:03');
INSERT INTO `permissions` VALUES (25, 'Pendaftaran_edit', 0, 'web', '2022-09-29 13:17:09', '2022-09-29 13:33:34');
INSERT INTO `permissions` VALUES (26, 'Pendaftaran_delete', 0, 'web', '2022-09-29 13:17:17', '2022-09-29 13:17:17');
INSERT INTO `permissions` VALUES (27, 'Pasien_list', 0, 'web', '2022-09-29 13:17:36', '2022-09-29 13:17:36');
INSERT INTO `permissions` VALUES (28, 'Pasien_create', 0, 'web', '2022-09-29 13:17:42', '2022-09-29 13:33:28');
INSERT INTO `permissions` VALUES (29, 'Pasien_edit', 0, 'web', '2022-09-29 13:17:55', '2022-09-29 13:17:55');
INSERT INTO `permissions` VALUES (30, 'Pasien_delete', 0, 'web', '2022-09-29 13:18:02', '2022-09-29 13:18:02');
INSERT INTO `permissions` VALUES (31, 'Layanan_list', 0, 'web', '2022-09-29 13:18:17', '2022-09-29 13:18:17');
INSERT INTO `permissions` VALUES (32, 'Layanan_create', 0, 'web', '2022-09-29 13:18:23', '2022-09-29 13:33:04');
INSERT INTO `permissions` VALUES (33, 'Layanan_edit', 0, 'web', '2022-09-29 13:18:30', '2022-09-29 13:18:30');
INSERT INTO `permissions` VALUES (34, 'Layanan_delete', 0, 'web', '2022-09-29 13:18:37', '2022-09-29 13:18:37');
INSERT INTO `permissions` VALUES (35, 'Hubungan-Keluarga_list', 0, 'web', '2022-09-29 13:19:13', '2022-09-29 13:19:13');
INSERT INTO `permissions` VALUES (36, 'Hubungan-Keluarga_create', 0, 'web', '2022-09-29 13:19:19', '2022-09-29 13:19:19');
INSERT INTO `permissions` VALUES (37, 'Hubungan-Keluarga_edit', 0, 'web', '2022-09-29 13:20:03', '2022-09-29 13:32:54');
INSERT INTO `permissions` VALUES (38, 'Hubungan-Keluarga_delete', 0, 'web', '2022-09-29 13:20:10', '2022-09-29 13:20:10');
INSERT INTO `permissions` VALUES (39, 'Pemeriksaan_list', 0, 'web', '2022-09-29 13:51:03', '2022-09-29 13:51:03');
INSERT INTO `permissions` VALUES (40, 'Pemeriksaan_edit', 0, 'web', '2022-09-29 13:51:10', '2022-09-29 13:51:10');
INSERT INTO `permissions` VALUES (42, 'Diagnosa-Umum_list', 0, 'web', '2022-09-29 13:58:31', '2022-10-20 10:09:09');
INSERT INTO `permissions` VALUES (43, 'Diagnosa-Umum_edit', 0, 'web', '2022-09-29 13:58:40', '2022-10-20 10:08:57');
INSERT INTO `permissions` VALUES (44, 'Diagnosa_list', 0, 'web', '2022-09-29 15:47:38', '2022-09-29 15:47:38');
INSERT INTO `permissions` VALUES (45, 'Diagnosa_create', 0, 'web', '2022-09-29 15:47:46', '2022-09-29 15:47:46');
INSERT INTO `permissions` VALUES (46, 'Diagnosa_edit', 0, 'web', '2022-09-29 15:47:52', '2022-09-29 15:47:52');
INSERT INTO `permissions` VALUES (47, 'Diagnosa_delete', 0, 'web', '2022-09-29 15:47:59', '2022-09-29 15:47:59');
INSERT INTO `permissions` VALUES (48, 'Pemeriksaan-gigi_list', 0, 'web', '2022-10-03 13:16:35', '2022-10-03 13:30:15');
INSERT INTO `permissions` VALUES (49, 'Pemeriksaan-gigi_create', 0, 'web', '2022-10-03 13:16:42', '2022-10-03 13:29:57');
INSERT INTO `permissions` VALUES (50, 'Pemeriksaan-gigi_edit', 0, 'web', '2022-10-03 13:16:50', '2022-10-03 13:30:09');
INSERT INTO `permissions` VALUES (51, 'Pemeriksaan-gigi_delete', 0, 'web', '2022-10-03 13:16:58', '2022-10-03 13:30:03');
INSERT INTO `permissions` VALUES (52, 'Poli_list', 0, 'web', '2022-10-04 09:00:21', '2022-10-04 09:00:21');
INSERT INTO `permissions` VALUES (53, 'Poli_create', 0, 'web', '2022-10-04 09:00:27', '2022-10-04 09:00:27');
INSERT INTO `permissions` VALUES (54, 'Poli_edit', 0, 'web', '2022-10-04 09:00:33', '2022-10-04 09:00:33');
INSERT INTO `permissions` VALUES (55, 'Poli_delete', 0, 'web', '2022-10-04 09:00:44', '2022-10-04 09:00:44');
INSERT INTO `permissions` VALUES (56, 'Medikamentosa_list', 0, 'web', '2022-10-05 09:00:01', '2022-10-05 09:00:36');
INSERT INTO `permissions` VALUES (57, 'Medikamentosa_create', 0, 'web', '2022-10-05 09:00:12', '2022-10-05 09:00:12');
INSERT INTO `permissions` VALUES (58, 'Medikamentosa_edit', 0, 'web', '2022-10-05 09:00:19', '2022-10-05 09:00:19');
INSERT INTO `permissions` VALUES (59, 'Medikamentosa_delete', 0, 'web', '2022-10-05 09:00:25', '2022-10-05 09:00:25');
INSERT INTO `permissions` VALUES (60, 'Tindakan_list', 0, 'web', '2022-10-05 09:00:47', '2022-10-05 09:00:47');
INSERT INTO `permissions` VALUES (61, 'Tindakan_create', 0, 'web', '2022-10-05 09:00:54', '2022-10-05 09:00:54');
INSERT INTO `permissions` VALUES (62, 'Tindakan_edit', 0, 'web', '2022-10-05 09:01:01', '2022-10-05 09:01:01');
INSERT INTO `permissions` VALUES (63, 'Tindakan_delete', 0, 'web', '2022-10-05 09:01:07', '2022-10-05 09:01:07');
INSERT INTO `permissions` VALUES (64, 'Diagnosa-Gigi_edit', 0, 'web', '2022-10-20 10:18:19', '2022-10-20 10:18:19');
INSERT INTO `permissions` VALUES (65, 'Diagnosa-Gigi_list', 0, 'web', '2022-10-20 10:18:29', '2022-10-20 10:18:29');
INSERT INTO `permissions` VALUES (66, 'Kunjungan_list', 0, 'web', '2022-10-20 11:29:59', '2022-10-20 11:29:59');
INSERT INTO `permissions` VALUES (67, 'Kunjungan-gigi_list', 0, 'web', '2022-10-20 11:30:06', '2022-10-20 11:30:06');
INSERT INTO `permissions` VALUES (68, 'Label_setting', 1, 'web', '2022-10-20 15:41:40', '2022-10-20 15:41:40');
INSERT INTO `permissions` VALUES (69, 'Label_kunjungan', 1, 'web', '2022-10-20 15:41:53', '2022-10-20 15:41:53');
INSERT INTO `permissions` VALUES (70, 'Kontrol-Informasi-Obat_create', 0, 'web', '2022-11-28 11:15:10', '2022-11-28 11:15:10');
INSERT INTO `permissions` VALUES (71, 'Kontrol-Informasi-Obat_delete', 0, 'web', '2022-11-28 11:15:23', '2022-11-28 11:15:23');
INSERT INTO `permissions` VALUES (72, 'Kontrol-Informasi-Obat_edit', 0, 'web', '2022-11-28 11:15:32', '2022-11-28 11:15:56');
INSERT INTO `permissions` VALUES (73, 'Kontrol-Informasi-Obat_list', 0, 'web', '2022-11-28 11:16:01', '2022-11-28 11:16:01');
INSERT INTO `permissions` VALUES (74, 'Log-Aktifitas_list', 1, 'web', '2022-12-02 14:56:04', '2022-12-02 14:56:04');

-- ----------------------------
-- Table structure for personal_access_tokens
-- ----------------------------
DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE `personal_access_tokens`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `personal_access_tokens_token_unique`(`token`) USING BTREE,
  INDEX `personal_access_tokens_tokenable_type_tokenable_id_index`(`tokenable_type`, `tokenable_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of personal_access_tokens
-- ----------------------------

-- ----------------------------
-- Table structure for polis
-- ----------------------------
DROP TABLE IF EXISTS `polis`;
CREATE TABLE `polis`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `poli` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of polis
-- ----------------------------
INSERT INTO `polis` VALUES (1, 'Umum', '2022-10-04 09:08:06', '2022-10-04 09:08:06');
INSERT INTO `polis` VALUES (2, 'Mata', '2022-10-04 09:08:13', '2022-10-04 09:08:13');
INSERT INTO `polis` VALUES (3, 'Gigi & Mulut', '2022-10-04 09:08:52', '2022-10-04 09:08:52');
INSERT INTO `polis` VALUES (4, 'KIA', '2022-10-04 09:08:57', '2022-10-04 09:08:57');

-- ----------------------------
-- Table structure for role_has_permissions
-- ----------------------------
DROP TABLE IF EXISTS `role_has_permissions`;
CREATE TABLE `role_has_permissions`  (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`, `role_id`) USING BTREE,
  INDEX `role_has_permissions_role_id_foreign`(`role_id`) USING BTREE,
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of role_has_permissions
-- ----------------------------
INSERT INTO `role_has_permissions` VALUES (1, 1);
INSERT INTO `role_has_permissions` VALUES (2, 1);
INSERT INTO `role_has_permissions` VALUES (3, 1);
INSERT INTO `role_has_permissions` VALUES (4, 1);
INSERT INTO `role_has_permissions` VALUES (5, 1);
INSERT INTO `role_has_permissions` VALUES (6, 1);
INSERT INTO `role_has_permissions` VALUES (7, 1);
INSERT INTO `role_has_permissions` VALUES (8, 1);
INSERT INTO `role_has_permissions` VALUES (15, 1);
INSERT INTO `role_has_permissions` VALUES (16, 1);
INSERT INTO `role_has_permissions` VALUES (17, 1);
INSERT INTO `role_has_permissions` VALUES (18, 1);
INSERT INTO `role_has_permissions` VALUES (19, 1);
INSERT INTO `role_has_permissions` VALUES (20, 1);
INSERT INTO `role_has_permissions` VALUES (21, 1);
INSERT INTO `role_has_permissions` VALUES (22, 1);
INSERT INTO `role_has_permissions` VALUES (23, 1);
INSERT INTO `role_has_permissions` VALUES (24, 1);
INSERT INTO `role_has_permissions` VALUES (25, 1);
INSERT INTO `role_has_permissions` VALUES (26, 1);
INSERT INTO `role_has_permissions` VALUES (27, 1);
INSERT INTO `role_has_permissions` VALUES (28, 1);
INSERT INTO `role_has_permissions` VALUES (29, 1);
INSERT INTO `role_has_permissions` VALUES (30, 1);
INSERT INTO `role_has_permissions` VALUES (31, 1);
INSERT INTO `role_has_permissions` VALUES (32, 1);
INSERT INTO `role_has_permissions` VALUES (33, 1);
INSERT INTO `role_has_permissions` VALUES (34, 1);
INSERT INTO `role_has_permissions` VALUES (35, 1);
INSERT INTO `role_has_permissions` VALUES (36, 1);
INSERT INTO `role_has_permissions` VALUES (37, 1);
INSERT INTO `role_has_permissions` VALUES (38, 1);
INSERT INTO `role_has_permissions` VALUES (39, 1);
INSERT INTO `role_has_permissions` VALUES (40, 1);
INSERT INTO `role_has_permissions` VALUES (42, 1);
INSERT INTO `role_has_permissions` VALUES (43, 1);
INSERT INTO `role_has_permissions` VALUES (44, 1);
INSERT INTO `role_has_permissions` VALUES (45, 1);
INSERT INTO `role_has_permissions` VALUES (46, 1);
INSERT INTO `role_has_permissions` VALUES (47, 1);
INSERT INTO `role_has_permissions` VALUES (48, 1);
INSERT INTO `role_has_permissions` VALUES (49, 1);
INSERT INTO `role_has_permissions` VALUES (50, 1);
INSERT INTO `role_has_permissions` VALUES (51, 1);
INSERT INTO `role_has_permissions` VALUES (52, 1);
INSERT INTO `role_has_permissions` VALUES (53, 1);
INSERT INTO `role_has_permissions` VALUES (54, 1);
INSERT INTO `role_has_permissions` VALUES (55, 1);
INSERT INTO `role_has_permissions` VALUES (56, 1);
INSERT INTO `role_has_permissions` VALUES (57, 1);
INSERT INTO `role_has_permissions` VALUES (58, 1);
INSERT INTO `role_has_permissions` VALUES (59, 1);
INSERT INTO `role_has_permissions` VALUES (60, 1);
INSERT INTO `role_has_permissions` VALUES (61, 1);
INSERT INTO `role_has_permissions` VALUES (62, 1);
INSERT INTO `role_has_permissions` VALUES (63, 1);
INSERT INTO `role_has_permissions` VALUES (64, 1);
INSERT INTO `role_has_permissions` VALUES (65, 1);
INSERT INTO `role_has_permissions` VALUES (66, 1);
INSERT INTO `role_has_permissions` VALUES (67, 1);
INSERT INTO `role_has_permissions` VALUES (68, 1);
INSERT INTO `role_has_permissions` VALUES (69, 1);
INSERT INTO `role_has_permissions` VALUES (70, 1);
INSERT INTO `role_has_permissions` VALUES (71, 1);
INSERT INTO `role_has_permissions` VALUES (72, 1);
INSERT INTO `role_has_permissions` VALUES (73, 1);
INSERT INTO `role_has_permissions` VALUES (74, 1);
INSERT INTO `role_has_permissions` VALUES (42, 2);
INSERT INTO `role_has_permissions` VALUES (43, 2);
INSERT INTO `role_has_permissions` VALUES (69, 2);
INSERT INTO `role_has_permissions` VALUES (39, 5);
INSERT INTO `role_has_permissions` VALUES (40, 5);
INSERT INTO `role_has_permissions` VALUES (69, 5);
INSERT INTO `role_has_permissions` VALUES (23, 6);
INSERT INTO `role_has_permissions` VALUES (24, 6);
INSERT INTO `role_has_permissions` VALUES (25, 6);
INSERT INTO `role_has_permissions` VALUES (27, 6);
INSERT INTO `role_has_permissions` VALUES (28, 6);
INSERT INTO `role_has_permissions` VALUES (29, 6);
INSERT INTO `role_has_permissions` VALUES (30, 6);
INSERT INTO `role_has_permissions` VALUES (66, 6);
INSERT INTO `role_has_permissions` VALUES (67, 6);
INSERT INTO `role_has_permissions` VALUES (69, 6);
INSERT INTO `role_has_permissions` VALUES (64, 7);
INSERT INTO `role_has_permissions` VALUES (65, 7);
INSERT INTO `role_has_permissions` VALUES (69, 7);
INSERT INTO `role_has_permissions` VALUES (70, 8);
INSERT INTO `role_has_permissions` VALUES (71, 8);
INSERT INTO `role_has_permissions` VALUES (72, 8);
INSERT INTO `role_has_permissions` VALUES (73, 8);
INSERT INTO `role_has_permissions` VALUES (42, 9);
INSERT INTO `role_has_permissions` VALUES (43, 9);
INSERT INTO `role_has_permissions` VALUES (69, 9);

-- ----------------------------
-- Table structure for roles
-- ----------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `roles_name_guard_name_unique`(`name`, `guard_name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of roles
-- ----------------------------
INSERT INTO `roles` VALUES (1, 'Administrator', 'web', '2022-09-19 13:59:30', '2022-09-19 13:59:30');
INSERT INTO `roles` VALUES (2, 'Dokter Umum', 'web', '2022-09-19 14:12:03', '2022-10-20 10:19:11');
INSERT INTO `roles` VALUES (5, 'Perawat', 'web', '2022-09-20 08:49:53', '2022-09-20 08:49:53');
INSERT INTO `roles` VALUES (6, 'Rekam Medis', 'web', '2022-09-20 08:50:10', '2022-12-05 13:29:30');
INSERT INTO `roles` VALUES (7, 'Dokter Gigi & Mulut', 'web', '2022-10-20 10:19:31', '2022-10-20 10:19:31');
INSERT INTO `roles` VALUES (8, 'Farmasi', 'web', '2022-11-28 11:16:36', '2022-11-28 11:16:36');
INSERT INTO `roles` VALUES (9, 'Bidan', 'web', '2022-12-02 10:46:54', '2022-12-02 10:46:54');

-- ----------------------------
-- Table structure for satuans
-- ----------------------------
DROP TABLE IF EXISTS `satuans`;
CREATE TABLE `satuans`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of satuans
-- ----------------------------
INSERT INTO `satuans` VALUES (1, 'FIS', '2022-10-05 10:52:44', '2022-10-05 10:52:44');
INSERT INTO `satuans` VALUES (2, 'Tablet', '2022-10-05 10:52:44', '2022-10-05 10:52:44');
INSERT INTO `satuans` VALUES (3, 'Tube', '2022-10-05 10:52:44', '2022-10-05 10:52:44');

-- ----------------------------
-- Table structure for sheet1
-- ----------------------------
DROP TABLE IF EXISTS `sheet1`;
CREATE TABLE `sheet1`  (
  `Id` int(10) NOT NULL,
  `tanggal` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `no_rm` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `nama_pasien` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `layanan_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `dokter_id` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `diagnoses` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  `created_at` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NULL DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sheet1
-- ----------------------------
INSERT INTO `sheet1` VALUES (1, '2022-09-16', '000858', 'Nayla Faiha', '2', '14', 'OF', '8');
INSERT INTO `sheet1` VALUES (2, '2022-09-16', '000858', 'Nayla Faiha', '2', '10', 'OF', '10');
INSERT INTO `sheet1` VALUES (3, '2022-09-16', NULL, 'Ahmad Arif', '2', '14', 'LBP', '8');
INSERT INTO `sheet1` VALUES (4, '2022-09-16', '000962', 'Efik Yusdiansyah', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (5, '2022-09-16', '000530', 'Tri Komala', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (6, '2022-09-16', '000004', 'Mia Verawati', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (7, '2022-09-16', '000114', 'Deti Herlinda', '2', '14', NULL, '8');
INSERT INTO `sheet1` VALUES (8, '2022-09-16', NULL, 'Iceu', '1', '14', 'Surat Sehat', '8');
INSERT INTO `sheet1` VALUES (9, '2022-09-16', NULL, 'Yoga', '1', '14', 'Surat Sehat', '8');
INSERT INTO `sheet1` VALUES (10, '2022-09-16', '000196', 'Siti Sunendiari', '2', '14', 'Edema legs', '8');
INSERT INTO `sheet1` VALUES (11, '2022-09-16', '000336', 'Dewi Rachmi', '2', '14', 'Vulnus', '8');
INSERT INTO `sheet1` VALUES (12, '2022-09-16', '000336', 'Dewi Rachmi', '2', '8', 'Vulnus', '8');
INSERT INTO `sheet1` VALUES (13, '2022-09-16', NULL, 'Alfira', '1', '14', 'Surat Sehat', '8');
INSERT INTO `sheet1` VALUES (14, '2022-09-16', '000139', 'Afra', '2', '14', NULL, '8');
INSERT INTO `sheet1` VALUES (15, '2022-09-16', NULL, 'm. riziq', '1', '14', 'Surat Sehat', '8');
INSERT INTO `sheet1` VALUES (16, '2022-09-16', '000748', 'Iqlima', '1', '14', 'Urticaria', '8');
INSERT INTO `sheet1` VALUES (17, '2022-09-16', NULL, 'Yasmin Putri', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (18, '2022-09-16', '000095', 'Vina ', '2', '14', 'headache', '8');
INSERT INTO `sheet1` VALUES (19, '2022-09-17', '001030', 'Ajeng Anggraeni', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (20, '2022-09-17', '001031', 'Winar Kurniawati', '1', '14', 'GEA', '8');
INSERT INTO `sheet1` VALUES (21, '2022-09-17', NULL, 'Gita Cantika', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (22, '2022-09-17', '000143', 'Archie', '2', '14', 'CC', '8');
INSERT INTO `sheet1` VALUES (23, '2022-09-17', '000196', 'Siti Sunendiari', '2', '14', 'edema pitting', '8');
INSERT INTO `sheet1` VALUES (24, '2022-09-17', NULL, 'Gina Giptia', '1', '14', 'Susp Pioderma', '8');
INSERT INTO `sheet1` VALUES (25, '2022-09-17', '001032', 'Tia Siti Roila', '1', '14', 'Susp Plantar Fascitis', '8');
INSERT INTO `sheet1` VALUES (26, '2022-09-19', NULL, 'Rizki M. Faisal', '1', '12', 'HT', '8');
INSERT INTO `sheet1` VALUES (27, '2022-09-19', '000991', 'Amin Budianto', '1', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (28, '2022-09-19', '000246', 'Solihin', '2', '12', 'Alergi', '8');
INSERT INTO `sheet1` VALUES (29, '2022-09-19', NULL, 'Wiki Angga', '2', '12', 'HT', '8');
INSERT INTO `sheet1` VALUES (30, '2022-09-19', NULL, 'Dielar Graha', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (31, '2022-09-19', NULL, 'Aslia Nur', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (32, '2022-09-19', NULL, 'Kanyaka', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (33, '2022-09-19', '000103', 'M. Roji Iskandar', '2', '12', 'HT', '8');
INSERT INTO `sheet1` VALUES (34, '2022-09-19', '001015', 'Syifa', '1', '12', 'Surat Sehat', '8');
INSERT INTO `sheet1` VALUES (35, '2022-09-19', NULL, 'Syahrir Zein', '1', '12', NULL, '8');
INSERT INTO `sheet1` VALUES (36, '2022-09-19', '000754', 'Githa Aulia', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (37, '2022-09-19', '000152', 'Nurfahmiyati', '2', '12', 'DM', '8');
INSERT INTO `sheet1` VALUES (38, '2022-09-19', NULL, 'Azzam Syaeful', '1', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (39, '2022-09-19', '000979', 'Dina Nabila', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (40, '2022-09-19', '000989', 'Ana Rusnayanti', '2', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (41, '2022-09-19', NULL, 'Neneng Nuraini', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (42, '2022-09-19', '000194', 'Septi Ramyati', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (43, '2022-09-19', '000193', 'Kayira Awalia', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (44, '2022-09-19', '000561', 'Tsaniya', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (45, '2022-09-19', '000984', 'Intan Rahmawati', '1', '12', 'Scurvy', '8');
INSERT INTO `sheet1` VALUES (46, '2022-09-19', '000493', 'Sofy Safarina', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (47, '2022-09-19', NULL, 'Khilda Ishmah', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (48, '2022-09-19', '000058', 'Dian Widya', '2', '12', 'Alergi', '8');
INSERT INTO `sheet1` VALUES (49, '2022-09-19', '000109', 'Hani Burhanudin', '2', '12', 'GEA', '8');
INSERT INTO `sheet1` VALUES (50, '2022-09-19', NULL, 'Chearra Ajeng', '1', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (51, '2022-09-19', NULL, 'Andalusia', '1', '8', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (52, '2022-09-19', '000405', 'Diamonalisa', '2', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (53, '2022-09-19', '000105', 'Dani Rachman', '2', '12', 'HT', '8');
INSERT INTO `sheet1` VALUES (54, '2022-09-19', '000491', 'Adi M. Rafli', '1', '12', 'OMA', '8');
INSERT INTO `sheet1` VALUES (55, '2022-09-19', '000983', 'Nanda Thalia', '1', '12', 'vertigo', '8');
INSERT INTO `sheet1` VALUES (56, '2022-09-19', '000104', 'Farah Azzahra', '2', '12', 'Skrining TB', '8');
INSERT INTO `sheet1` VALUES (57, '2022-09-19', NULL, 'Novie Fransisca', '2', '12', 'Myopia', '8');
INSERT INTO `sheet1` VALUES (58, '2022-09-20', NULL, 'Suci Utami', '2', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (59, '2022-09-20', '000546', 'Ibrahim Zaidan', '2', '11', 'DKI', '7');
INSERT INTO `sheet1` VALUES (60, '2022-09-20', '000546', 'Dinara Amalia', '2', '11', 'Insect Bite', '7');
INSERT INTO `sheet1` VALUES (61, '2022-09-20', '001046', 'Devi Herlina', '1', '11', 'Dermatitis', '7');
INSERT INTO `sheet1` VALUES (62, '2022-09-20', NULL, 'Rodliyah Kuza\'i', '2', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (63, '2022-09-20', NULL, 'Elvina Istiazah', '1', '11', 'Gastritis', '7');
INSERT INTO `sheet1` VALUES (64, '2022-09-20', '000127', 'Yasmin  Nur Yulianti', '1', '11', 'Urtikaria', '7');
INSERT INTO `sheet1` VALUES (65, '2022-09-20', NULL, 'M. Rizal Syawal', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (66, '2022-09-20', '000598', 'Izmi Nanda', '2', '11', 'Milliana', '7');
INSERT INTO `sheet1` VALUES (67, '2022-09-20', '000444', 'Rifda Syakura', '2', '11', 'Blepalitis', '7');
INSERT INTO `sheet1` VALUES (68, '2022-09-20', '001045', 'Wahyu Yuhana', '2', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (69, '2022-09-20', '001041', 'Munna Muzziah', '1', '11', 'Diare Akut', '7');
INSERT INTO `sheet1` VALUES (70, '2022-09-20', '000700', 'Wida Ayu', '2', '11', 'Sinusitis', '7');
INSERT INTO `sheet1` VALUES (71, '2022-09-20', '000822', 'Eka Hapsari', '2', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (72, '2022-09-20', '001040', 'Delina Mutiara', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (73, '2022-09-20', NULL, 'Arifin Syatibi', '2', '11', 'Dyspepsia', '7');
INSERT INTO `sheet1` VALUES (74, '2022-09-20', NULL, 'Hasna Resnaviani', '1', '11', 'AB', '7');
INSERT INTO `sheet1` VALUES (75, '2022-09-20', NULL, 'Thoriq', '1', '11', 'Haemorhoid Gr I', '7');
INSERT INTO `sheet1` VALUES (76, '2022-09-20', '001039', 'Amelda Oktapia', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (77, '2022-09-20', NULL, 'Ilma Rizkya', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (78, '2022-09-20', NULL, 'Neneng Nuraini', '2', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (79, '2022-09-20', NULL, 'Zahra Ainayah', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (80, '2022-09-20', '000882', 'Arif Fauzi', '2', '11', 'Migrain', '7');
INSERT INTO `sheet1` VALUES (81, '2022-09-20', '000559', 'Imas Sadiah', '2', '11', 'Dislocation Genu', '7');
INSERT INTO `sheet1` VALUES (82, '2022-09-20', NULL, 'M. Amir', '2', '11', NULL, '8');
INSERT INTO `sheet1` VALUES (83, '2022-09-20', NULL, 'Aurora Andalusia', '2', '10', 'ISPA', NULL);
INSERT INTO `sheet1` VALUES (84, '2022-09-21', '001095', 'Risma Nurhayati', '2', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (85, '2022-09-21', '000050', 'Eneng Nurlaili', '2', '11', 'Dermatitis', '8');
INSERT INTO `sheet1` VALUES (86, '2022-09-21', '000703', 'Adji Wafi', '2', '11', 'Dermatitis', '8');
INSERT INTO `sheet1` VALUES (87, '2022-09-21', NULL, 'M. Yasni Ishak', '1', '11', 'V. Excoriatum', '8');
INSERT INTO `sheet1` VALUES (88, '2022-09-21', '001069', 'Riswanto', '1', '11', 'Cefalgia', '8');
INSERT INTO `sheet1` VALUES (89, '2022-09-21', '001066', 'Tasya Aspiranti', '2', '11', 'Myalgia', '8');
INSERT INTO `sheet1` VALUES (90, '2022-09-21', '000067', 'Atty Sofiyanty', '2', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (91, '2022-09-21', '001098', 'Ridwan Mesya', '2', '11', 'Hordeolum', '8');
INSERT INTO `sheet1` VALUES (92, '2022-09-21', '000682', 'Zaenal', '2', '11', 'Fatigue', '8');
INSERT INTO `sheet1` VALUES (93, '2022-09-21', NULL, 'Natasha', '1', '11', 'Dysmenore', '8');
INSERT INTO `sheet1` VALUES (94, '2022-09-21', NULL, 'La Syafa', '1', '11', 'Hordeolum', '8');
INSERT INTO `sheet1` VALUES (95, '2022-09-21', NULL, 'Andara Najla', '2', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (96, '2022-09-21', NULL, 'Biyan Farikh', '1', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (97, '2022-09-21', '000361', 'Della Tresnawati', '1', '11', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (98, '2022-09-21', '000616', 'Yadi Supriadi', '2', '11', 'Konsultasi', '8');
INSERT INTO `sheet1` VALUES (99, '2022-09-21', NULL, 'Herdi Liana N', '1', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (100, '2022-09-22', NULL, 'Fida Surtiniyati', '1', '12', 'Dermatitis', '8');
INSERT INTO `sheet1` VALUES (101, '2022-09-22', '000372', 'M. Azhar', '2', '12', 'Dermatitis', '8');
INSERT INTO `sheet1` VALUES (102, '2022-09-22', '000060', 'Cakra Buana', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (103, '2022-09-22', NULL, 'Siti Quraesin', '2', '12', 'Herpes', '8');
INSERT INTO `sheet1` VALUES (104, '2022-09-22', NULL, 'Inka Aulia', '1', '12', 'VE', '8');
INSERT INTO `sheet1` VALUES (105, '2022-09-22', NULL, 'Inka Aulia', '1', '8', 'VE', '8');
INSERT INTO `sheet1` VALUES (106, '2022-09-22', '000954', 'Rd. Adji', '1', '12', 'DM Type II', '8');
INSERT INTO `sheet1` VALUES (107, '2022-09-22', NULL, 'Sinta Dewi', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (108, '2022-09-22', NULL, 'Desiwati', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (109, '2022-09-22', '000239', 'Nani Sutarni', '1', '12', 'DM Type II', '8');
INSERT INTO `sheet1` VALUES (110, '2022-09-22', '001090', 'Hirawati Oemar', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (111, '2022-09-22', NULL, 'M. Sodiq', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (112, '2022-09-22', '000563', 'Ade Rokayah', '2', '12', 'Ekstraksi Kuku', '8');
INSERT INTO `sheet1` VALUES (113, '2022-09-22', '000859', 'Ade Rokayah', '2', '8', 'Ekstraksi Kuku', '8');
INSERT INTO `sheet1` VALUES (114, '2022-09-22', NULL, 'Abdullah Abdul', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (115, '2022-09-22', '001518', 'Nur Marlina', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (116, '2022-09-22', '000208', 'salma hayfa', '1', '12', NULL, '8');
INSERT INTO `sheet1` VALUES (117, '2022-09-22', '000981', 'Vinka Khaerunnisa', '1', '12', 'OF', '8');
INSERT INTO `sheet1` VALUES (118, '2022-09-22', '000981', 'Vinka Khaerunnisa', '1', '8', 'OF', '8');
INSERT INTO `sheet1` VALUES (119, '2022-09-22', '000420', 'Syauqina', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (120, '2022-09-22', '000065', 'Dadan Muchsin', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (121, '2022-09-22', NULL, 'Andini Putri', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (122, '2022-09-22', '001052', 'Mira Santika', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (123, '2022-09-22', '000059', 'Nurul Tresnasari', '2', '10', 'Hyperplasia Endometrium', NULL);
INSERT INTO `sheet1` VALUES (124, '2022-09-23', '001097', 'Tuti Sumiatiningsih', '2', '14', 'GERD', '8');
INSERT INTO `sheet1` VALUES (125, '2022-09-23', '001055', 'Tarisa Perolin', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (126, '2022-09-23', NULL, 'Aisyah', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (127, '2022-09-23', NULL, 'Athallah Farhan', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (128, '2022-09-23', NULL, 'Nabila', '1', '14', 'OF + ISPA', '8');
INSERT INTO `sheet1` VALUES (129, '2022-09-23', NULL, 'Afriani', '1', '14', 'Headache', '8');
INSERT INTO `sheet1` VALUES (130, '2022-09-23', '000066', 'Nadira Hasna', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (131, '2022-09-23', NULL, 'Tiara Aulia', '1', '14', 'CC', '8');
INSERT INTO `sheet1` VALUES (132, '2022-09-23', '001058', 'Hanifan Musliman', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (133, '2022-09-23', '001057', 'Adhika Afriadi', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (134, '2022-09-23', '000789', 'Kamayara Aluna', '2', '14', 'OF', '8');
INSERT INTO `sheet1` VALUES (135, '2022-09-23', '000686', 'Wida Dwi', '2', '14', 'Konsultasi', '8');
INSERT INTO `sheet1` VALUES (136, '2022-09-23', '000671', 'Nasya', '2', '14', 'Hordeolum Chronic', '8');
INSERT INTO `sheet1` VALUES (137, '2022-09-23', '001062', 'Citra Britney', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (138, '2022-09-23', NULL, 'Riyadh Athif', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (139, '2022-09-23', NULL, 'Tarra Tiffani', '2', '14', 'Cyst Ganglion', '8');
INSERT INTO `sheet1` VALUES (140, '2022-09-23', '001349', 'Ridwan Dharmawan', '2', '15', 'Myopia', '8');
INSERT INTO `sheet1` VALUES (141, '2022-09-23', NULL, 'Frahari Perdana Puta', '2', '15', 'Myopia', '8');
INSERT INTO `sheet1` VALUES (142, '2022-09-23', NULL, 'Rhida Merlian', '1', '15', NULL, '8');
INSERT INTO `sheet1` VALUES (143, '2022-09-23', '001061', 'Haikal Nugraha', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (144, '2022-09-23', NULL, 'M. Rafi', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (145, '2022-09-23', NULL, 'Nisrina Fawwazi', '1', '14', 'GEA', '8');
INSERT INTO `sheet1` VALUES (146, '2022-09-23', '000744', 'Hafy Kalief', '2', '14', 'Dermatitis', '8');
INSERT INTO `sheet1` VALUES (147, '2022-09-24', NULL, 'Aqsya Shaista', '1', '10', NULL, NULL);
INSERT INTO `sheet1` VALUES (148, '2022-09-24', '000166', 'Aurora', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (149, '2022-09-24', '000377', 'Desi Nataly', '2', '14', 'TFA', '8');
INSERT INTO `sheet1` VALUES (150, '2022-09-24', '000714', 'Wina Erwina', '2', '14', 'TFA', '8');
INSERT INTO `sheet1` VALUES (151, '2022-09-24', '000713', 'Nadhira', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (152, '2022-09-24', '000154', 'Endang S', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (153, '2022-09-24', NULL, 'M. Iqbal Anshary', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (154, '2022-09-24', NULL, 'Muammar Hanafi', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (155, '2022-09-24', NULL, 'M. Kenzie', '2', '14', 'OF', '8');
INSERT INTO `sheet1` VALUES (156, '2022-09-26', '000196', 'Siti Sunendiari', '2', '12', 'Katarak', '8');
INSERT INTO `sheet1` VALUES (157, '2022-09-26', '000164', 'Helliana', '2', '12', 'HT', '8');
INSERT INTO `sheet1` VALUES (158, '2022-09-26', '000171', 'Agung Rahmat', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (159, '2022-09-26', NULL, 'Fidini Kamilah', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (160, '2022-09-26', NULL, 'Kayla Askadina', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (161, '2022-09-26', '000859', 'Ade Rokayah', '2', '8', 'Kontrol', '8');
INSERT INTO `sheet1` VALUES (162, '2022-09-26', '000841', 'Noer Fitriyani', '2', '12', 'gastritis', '8');
INSERT INTO `sheet1` VALUES (163, '2022-09-26', NULL, 'Mestiya', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (164, '2022-09-26', NULL, 'Hafidzah', '2', '12', 'Konjungtivitis', '8');
INSERT INTO `sheet1` VALUES (165, '2022-09-26', '001121', 'Mimin Maemunah', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (166, '2022-09-26', '000152', 'Nurfahmiyati', '2', '12', 'DM type II', '8');
INSERT INTO `sheet1` VALUES (167, '2022-09-26', '000272', 'Siti Komalasari', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (168, '2022-09-26', '000954', 'Rd. Adji', '1', '12', 'DM', '8');
INSERT INTO `sheet1` VALUES (169, '2022-09-26', '000700', 'Wida Ayu', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (170, '2022-09-26', NULL, 'Tiara Ayu', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (171, '2022-09-26', '000372', 'M. Azhar', '2', '12', 'Urticaria', '8');
INSERT INTO `sheet1` VALUES (172, '2022-09-26', '000231', 'Shofia Hanifah', '2', '12', 'gastritis', '8');
INSERT INTO `sheet1` VALUES (173, '2022-09-26', NULL, 'Adinda Riska', '1', '12', 'gastritis', '8');
INSERT INTO `sheet1` VALUES (174, '2022-09-26', NULL, 'Silvia Putri', '1', '12', 'Susp DHF', '8');
INSERT INTO `sheet1` VALUES (175, '2022-09-26', NULL, 'Silvia Putri', '1', '8', 'Susp DHF', '8');
INSERT INTO `sheet1` VALUES (176, '2022-09-26', NULL, 'Resti Hilyatun', '1', '12', 'Dyspepsia', '8');
INSERT INTO `sheet1` VALUES (177, '2022-09-26', NULL, 'ira elina', '1', '12', 'Urticaria', '8');
INSERT INTO `sheet1` VALUES (178, '2022-09-26', '001118', 'Wulan', '1', '12', 'TFA', '8');
INSERT INTO `sheet1` VALUES (179, '2022-09-26', NULL, 'Asyifatu', '1', '12', 'Konjungtivitis', '8');
INSERT INTO `sheet1` VALUES (180, '2022-09-26', '001127', 'Rizki Mulyana', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (181, '2022-09-26', '000727', 'dr. Widayanti', '2', '12', 'HT', '8');
INSERT INTO `sheet1` VALUES (182, '2022-09-26', '000442', 'Wiwi Suryati', '2', '12', 'Radiculopathy', '8');
INSERT INTO `sheet1` VALUES (183, '2022-09-26', '000069', 'Wiwi Widaningrum', '2', '12', 'Post Stroke', '8');
INSERT INTO `sheet1` VALUES (184, '2022-09-27', '000504', 'Rio Hidayat', '1', '11', 'Diare, ISPA', '7');
INSERT INTO `sheet1` VALUES (185, '2022-09-27', NULL, 'Yinyin Zuyyina', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (186, '2022-09-27', '001101', 'Lathansya Mulya', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (187, '2022-09-27', '001100', 'Nabila Amalia', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (188, '2022-09-27', '000011', 'Melia Fitri Irawan', '1', '11', 'Urticaria, Lympadenitis', '7');
INSERT INTO `sheet1` VALUES (189, '2022-09-27', NULL, 'Ratu Tarya Alieska', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (190, '2022-09-27', '000367', 'Nuzul Putri Deliani', '1', '11', 'Rhinitis Alergi', '7');
INSERT INTO `sheet1` VALUES (191, '2022-09-27', '000359', 'Doris Yuliana', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (192, '2022-09-27', '001088', 'Sania Nurhakiki', '1', '11', 'Konjungtifitis, migraine', '7');
INSERT INTO `sheet1` VALUES (193, '2022-09-27', NULL, 'Lidya Karlena', '2', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (194, '2022-09-27', NULL, 'Dinara Amalia', '2', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (195, '2022-09-27', '000397', 'Sahla Amalia', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (196, '2022-09-27', '001074', 'Dede Muslih', '2', '11', 'DM Type II', '7');
INSERT INTO `sheet1` VALUES (197, '2022-09-27', NULL, 'Naura Syahira', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (198, '2022-09-27', '001086', 'Mutiara Fadilah', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (199, '2022-09-27', NULL, 'Salman AL Farizi', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (200, '2022-09-27', '001084', 'Siti Ayu Nurholishah', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (201, '2022-09-27', '001083', 'Zahra Aulia Habibah', '1', '11', 'Gastritis, DKI', '7');
INSERT INTO `sheet1` VALUES (202, '2022-09-27', '000452', 'Malki Ahmad', '2', '11', 'DM Type II', '7');
INSERT INTO `sheet1` VALUES (203, '2022-09-27', '000536', 'Lisa Widawati', '2', '11', 'CHD', '7');
INSERT INTO `sheet1` VALUES (204, '2022-09-27', '001082', 'Khoerunnisa Prihatini', '1', '11', 'Diare, ISPA', '7');
INSERT INTO `sheet1` VALUES (205, '2022-09-27', '001081', 'Etikania', '1', '11', 'Migraine', '7');
INSERT INTO `sheet1` VALUES (206, '2022-09-27', '000077', 'M. Abdurahman', '2', '11', 'ISPA, DM Type II', '7');
INSERT INTO `sheet1` VALUES (207, '2022-09-27', NULL, 'M. Rafli', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (208, '2022-09-27', '000473', 'Ira Safitri', '2', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (209, '2022-09-27', NULL, 'Kirani Ramadhina', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (210, '2022-09-27', NULL, 'Alesha Kinara', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (211, '2022-09-27', '000964', 'Amrullah', '2', '11', 'Colic Abdomen', '7');
INSERT INTO `sheet1` VALUES (212, '2022-09-27', '001079', 'Hana Dhia Salsabila', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (213, '2022-09-27', '001073', 'Yani Cahyani', '2', '11', 'Tinitus', '7');
INSERT INTO `sheet1` VALUES (214, '2022-09-27', '000703', 'Adji Wafi', '2', '11', NULL, '7');
INSERT INTO `sheet1` VALUES (215, '2022-09-27', '001078', 'Julianti', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (216, '2022-09-27', NULL, 'Winda Fadhilah', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (217, '2022-09-27', '000488', 'Selamat', '2', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (218, '2022-09-27', '001076', 'Fazira Agustina', '1', '11', 'FA', '7');
INSERT INTO `sheet1` VALUES (219, '2022-09-27', '001075', 'Sarah Gunawan', '1', '11', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (220, '2022-09-27', '000216', 'Tata Faturahman', '2', '11', 'DM type II', '8');
INSERT INTO `sheet1` VALUES (221, '2022-09-27', '000215', 'N. Cucu Herawati', '2', '11', 'HT', '8');
INSERT INTO `sheet1` VALUES (222, '2022-09-27', NULL, 'Fidia Alfafa', '1', '11', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (223, '2022-09-28', NULL, 'Rafi M. Shidiq', '1', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (224, '2022-09-28', NULL, 'Gina Nur F', '1', '11', 'Urticaria', '8');
INSERT INTO `sheet1` VALUES (225, '2022-09-28', NULL, 'Lulu Alawiyah', '1', '11', 'Hordeolum', '8');
INSERT INTO `sheet1` VALUES (226, '2022-09-28', '001177', 'Agnia Karimah', '1', '11', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (227, '2022-09-28', '001172', 'Annisya Raudhatul', '1', '11', 'CC', '8');
INSERT INTO `sheet1` VALUES (228, '2022-09-28', '000185', 'Muhdiyah', '2', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (229, '2022-09-28', '001212', 'Dadang Kurnia', '2', '11', 'Myalgia', '8');
INSERT INTO `sheet1` VALUES (230, '2022-09-28', NULL, 'Siti Ainun', '1', '11', 'DKI', '8');
INSERT INTO `sheet1` VALUES (231, '2022-09-28', NULL, 'M. Baihawafi', '1', '11', 'Urticaria', '8');
INSERT INTO `sheet1` VALUES (232, '2022-09-28', NULL, 'Nazwa Aulya', '1', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (233, '2022-09-28', '000567', 'Syifa Andhiya', '1', '11', 'GEA', '8');
INSERT INTO `sheet1` VALUES (234, '2022-09-28', '001009', 'Azka Dara', '1', '11', 'Dermatitis', '8');
INSERT INTO `sheet1` VALUES (235, '2022-09-28', NULL, 'Nadhira Nurul', '1', '11', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (236, '2022-09-28', '001183', 'Fauzia Farida', '2', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (237, '2022-09-28', NULL, 'Fajar Insan', '1', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (238, '2022-09-28', '000744', 'Hafy Kalief', '2', '11', 'Urticaria', '8');
INSERT INTO `sheet1` VALUES (239, '2022-09-28', NULL, 'Raihanna Maulida', '1', '11', 'Stomatitis', '8');
INSERT INTO `sheet1` VALUES (240, '2022-09-28', '000775', 'Ingka Mardiana', '1', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (241, '2022-09-28', NULL, 'Candra Kirana', '1', '11', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (242, '2022-09-28', '000372', 'M. Azhar', '2', '11', 'Perforasi Membran Timpani', '8');
INSERT INTO `sheet1` VALUES (243, '2022-09-28', '000753', 'Siti Quraesin', '2', '11', 'Herpes Zooster', '8');
INSERT INTO `sheet1` VALUES (244, '2022-09-28', NULL, 'Jihan', '1', '11', 'Tyroid Enlargement', '8');
INSERT INTO `sheet1` VALUES (245, '2022-09-28', NULL, 'La Syafa ', '1', '11', 'Susp Corpal', '8');
INSERT INTO `sheet1` VALUES (246, '2022-09-28', NULL, 'Kazumi Malaika', '2', '10', 'Imunisasi', NULL);
INSERT INTO `sheet1` VALUES (247, '2022-09-28', NULL, 'Nida Muslihatul', '2', '10', 'ISPA', NULL);
INSERT INTO `sheet1` VALUES (248, '2022-09-29', NULL, 'M. Iqbal', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (249, '2022-09-29', '001195', 'Asri Lestari', '1', '12', 'Herpes Zooster', '8');
INSERT INTO `sheet1` VALUES (250, '2022-09-29', '000911', 'Mulki Araf', '1', '12', 'Kontrol', '8');
INSERT INTO `sheet1` VALUES (251, '2022-09-29', '000911', 'Mulki Araf', '1', '8', 'Kontrol', '8');
INSERT INTO `sheet1` VALUES (252, '2022-09-29', '001116', 'Linda Pulungan', '2', '12', 'OA', '8');
INSERT INTO `sheet1` VALUES (253, '2022-09-29', NULL, 'Dita Aulia', '1', '12', 'Combustio', '8');
INSERT INTO `sheet1` VALUES (254, '2022-09-29', '001212', 'Dadang Kurnia', '2', '12', 'Serumen Plug', '8');
INSERT INTO `sheet1` VALUES (255, '2022-09-29', NULL, 'Nur Fita', '1', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (256, '2022-09-29', NULL, 'Nur Fita', '1', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (257, '2022-09-29', NULL, 'Nur Fita', '1', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (258, '2022-09-29', NULL, 'Daffa Yoana', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (259, '2022-09-29', '000649', 'Suci Utami', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (260, '2022-09-29', NULL, 'Intan Yuliana', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (261, '2022-09-29', NULL, 'Syahdila', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (262, '2022-09-29', '000981', 'vinka', '1', '12', 'Malaise', '8');
INSERT INTO `sheet1` VALUES (263, '2022-09-29', '001115', 'Arini', '2', '12', 'HT', '8');
INSERT INTO `sheet1` VALUES (264, '2022-09-29', NULL, 'Salsabila Shalfa', '1', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (265, '2022-09-30', NULL, 'Rd. AJi Muhamad', '1', '15', 'Susp. Retinopati Diabeticum', '7');
INSERT INTO `sheet1` VALUES (266, '2022-09-30', '001106', 'Putri Nur Muthmainah', '2', '15', 'Myopia', '7');
INSERT INTO `sheet1` VALUES (267, '2022-09-30', NULL, 'Nur Tuti Khusnul', '1', '15', 'Myopia simplex', '7');
INSERT INTO `sheet1` VALUES (268, '2022-09-30', '001104', 'Putri Aulia Susilo', '2', '15', 'Myopia', '7');
INSERT INTO `sheet1` VALUES (269, '2022-09-30', NULL, 'Shalshabilah Ananda', '1', '14', 'Gastritis', '7');
INSERT INTO `sheet1` VALUES (270, '2022-09-30', NULL, 'Dinda', '1', '14', 'Surat Keterangan Sehat', '8');
INSERT INTO `sheet1` VALUES (271, '2022-09-30', '001103', 'Vivie Sulistiawati', '1', '14', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (272, '2022-09-30', '000803', 'Fadhlul Razak', '1', '14', 'Urticaria, Purpura ', '7');
INSERT INTO `sheet1` VALUES (273, '2022-09-30', '000684', 'Asep Edi', '2', '14', 'ISPA', '7');
INSERT INTO `sheet1` VALUES (274, '2022-09-30', '000849', 'Mutiara Syoba\'ah', '2', '10', 'G1P0A0 gr 11-12 mgg', NULL);
INSERT INTO `sheet1` VALUES (275, '2022-09-30', NULL, 'Adam', '2', '10', 'Imunisasi', NULL);
INSERT INTO `sheet1` VALUES (276, '2022-09-30', '000272', 'Siti Komalasari', '2', '12', 'Cefalgia', '8');
INSERT INTO `sheet1` VALUES (277, '2022-09-30', NULL, 'M. Rofiq', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (278, '2022-09-30', NULL, 'Resti Apriyani', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (279, '2022-09-30', '001107', 'Tri Ambarwati', '1', '12', 'Vertigo', '8');
INSERT INTO `sheet1` VALUES (280, '2022-09-30', NULL, 'Afwa Azkury', '1', '12', 'Calazion', '8');
INSERT INTO `sheet1` VALUES (281, '2022-09-30', NULL, 'Aryati', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (282, '2022-09-30', NULL, 'Aryati', '1', '8', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (283, '2022-09-30', NULL, 'M. Ramdan', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (284, '2022-09-30', '000082', 'Atih Rohaeti', '2', '12', 'GEA', '8');
INSERT INTO `sheet1` VALUES (285, '2022-10-01', NULL, 'Deny Kusuma Andri', '1', '14', 'skrining', '8');
INSERT INTO `sheet1` VALUES (286, '2022-10-01', '000167', 'Kenny Mauddi', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (287, '2022-10-01', NULL, 'Sumantri Pera', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (288, '2022-10-01', '000014', 'iin kodriani', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (289, '2022-10-01', NULL, 'Novita Najwa', '1', '14', 'GEA', '8');
INSERT INTO `sheet1` VALUES (290, '2022-10-01', NULL, 'M. Azhar', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (291, '2022-10-01', '000995', 'Erlisa Irawati', '1', '14', 'TTH', '8');
INSERT INTO `sheet1` VALUES (292, '2022-10-03', NULL, 'Umamah Rizky', '1', '14', 'Dispepsia', '8');
INSERT INTO `sheet1` VALUES (293, '2022-10-03', '001206', 'Farhan Hilal', '1', '14', 'Psoriasis Gutata', '8');
INSERT INTO `sheet1` VALUES (294, '2022-10-03', '000281', 'Abdul Haris', '1', '14', 'OF', '8');
INSERT INTO `sheet1` VALUES (295, '2022-10-03', '000517', 'Afif Januar', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (296, '2022-10-03', '000077', 'Prof M. Abdurrahman', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (297, '2022-10-03', NULL, 'Zahwa Raskhy', '2', '14', 'Urticaria', '8');
INSERT INTO `sheet1` VALUES (298, '2022-10-03', '000684', 'Asep Edi', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (299, '2022-10-03', '001201', 'Malihatul Amaliyah', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (300, '2022-10-03', '000082', 'Atih Rohaeti', '2', '14', 'Dispepsia', '8');
INSERT INTO `sheet1` VALUES (301, '2022-10-03', '000914', 'Agus Iman', '2', '14', 'Hematuri', '8');
INSERT INTO `sheet1` VALUES (302, '2022-10-03', NULL, 'Devi Nur A', '1', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (303, '2022-10-03', NULL, 'Sri Ayuni', '1', '14', 'Urticaria', '8');
INSERT INTO `sheet1` VALUES (304, '2022-10-03', '001205', 'Denita Salsabila', '1', '14', 'TFA', '8');
INSERT INTO `sheet1` VALUES (305, '2022-10-03', '000732', 'M. Guntur', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (306, '2022-10-03', '001210', 'Lesmana Putra', '2', '8', 'Arthritis', '8');
INSERT INTO `sheet1` VALUES (307, '2022-10-03', NULL, 'Fitria Noervitha', '1', '14', 'GEA', '8');
INSERT INTO `sheet1` VALUES (308, '2022-10-03', '000194', 'Septi Ramyanti', '2', '14', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (309, '2022-10-03', NULL, 'Yusuf Ambar', '2', '14', 'Kontrol', '8');
INSERT INTO `sheet1` VALUES (310, '2022-10-03', '001196', 'Alifia Nur Shafa', '1', '12', 'Gastritis', '8');
INSERT INTO `sheet1` VALUES (311, '2022-10-03', NULL, 'Shabrina Arsyanti', '2', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (312, '2022-10-03', '001185', 'Yuyun Aprilia', '1', '12', 'CC', '8');
INSERT INTO `sheet1` VALUES (313, '2022-10-03', '001186', 'Rahmat Laurame', '1', '12', 'GEA', '8');
INSERT INTO `sheet1` VALUES (314, '2022-10-03', NULL, 'Aliefvyan Fachri', '1', '12', 'VL', '8');
INSERT INTO `sheet1` VALUES (315, '2022-10-03', NULL, 'Aliefvyan Fachri', '1', '8', 'VL', '8');
INSERT INTO `sheet1` VALUES (316, '2022-10-03', NULL, 'Sandri Lady', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (317, '2022-10-03', '007474', 'Dika Lukmana', '1', '12', 'Hemoroid', '8');
INSERT INTO `sheet1` VALUES (318, '2022-10-03', '000754', 'Githa Aulia', '1', '12', 'dermatitis', '8');
INSERT INTO `sheet1` VALUES (319, '2022-10-03', '000248', 'Andri Luvita', '2', '12', NULL, '8');
INSERT INTO `sheet1` VALUES (320, '2022-10-03', NULL, 'M. Alfansa', '1', '12', 'Urticaria', '8');
INSERT INTO `sheet1` VALUES (321, '2022-10-03', NULL, 'M. Dony Oktari', '1', '12', 'FA', '8');
INSERT INTO `sheet1` VALUES (322, '2022-10-03', '001199', 'Dea Aurelia', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (323, '2022-10-03', '001198', 'Robiansah', '1', '12', 'ISPA', '8');
INSERT INTO `sheet1` VALUES (324, '2022-10-03', NULL, 'Alif Fathur', '1', '12', 'Asma Bronchiale ex Acute', '8');
INSERT INTO `sheet1` VALUES (325, '2022-10-03', NULL, 'Alif Fathur', '1', '8', 'Asma Bronchiale ex Acute', '8');

-- ----------------------------
-- Table structure for tindakans
-- ----------------------------
DROP TABLE IF EXISTS `tindakans`;
CREATE TABLE `tindakans`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `tarif` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 52 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tindakans
-- ----------------------------
INSERT INTO `tindakans` VALUES (1, 'Ekstraksi ø≤ 2 cm', '170000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (2, 'Ekstraks ø≥ 2 cm', '220000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (3, 'Copral Minor telinga', '35000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (4, 'Insisi Abses', '50000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (5, 'Cros Insisi', '50000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (6, 'Eksterpasi kuku', '150000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (7, 'Ekstraksi Serumen', '35000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (8, 'Hecting 1-3 Jahitan', '150000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (9, 'Hecting selanjutnya', '20000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (10, 'Aff Hecting (per hecting)', '7000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (11, 'Spooling Telinga', '50000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (12, 'EKG', '75000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (13, 'Injeksi i.v', '20000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (14, 'Injeksi i.m', '10000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (15, 'Injeksi i.c', '10000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (16, 'Injeksi s.c', '10000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (17, 'Irigasi Mata', '80000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (18, 'Nebu', '40000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (19, 'WT / GV Ringan', '40000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (20, 'WT / GV Sedang', '70000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (21, 'WT / GV Berat', '100000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (22, 'Debridement', '40000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (23, 'Col', '35000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (24, 'GD', '20000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (25, 'AU', '25000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (26, 'Kemas Ulang Resep', '2500', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (27, 'Racikan Cair/resep', '7500', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (28, 'Racikan Solid/resep', '7500', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (29, 'Racikan Semisolid/resep', '7500', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (30, 'Racik Kapsul & Puyer/bungkus/kaps', '500', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (31, 'Solid Resep', '7500', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (32, 'Swab Antigen', '30000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (33, 'PCR', '30000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (34, 'Pemeriksaan Mata', '40000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (35, 'Persalinan pervaginam', '700000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (36, 'ANC', '50000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (37, 'PNC', '25000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (38, 'Pemeriksaan BBL', '25000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (39, 'KB Cyclo/Depo', '15000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (40, 'KB Pasang IUD', '100000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (41, 'KB Lepas IUD', '100000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (42, 'Vaksin BCG', '40000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (43, 'Vaksin TD', '15000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (44, 'Vaksin HB 0', '35000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (45, 'Vaksin Campak', '40000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (46, 'Vaksin DPT', '35000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (47, 'Vaksin IPV', '40000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (48, 'Vaksin PCV', '40000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (49, 'Vaksin Polio', '15000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (50, 'Kontrol IUD', '40000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');
INSERT INTO `tindakans` VALUES (51, 'Breastcare', '65000', '2022-10-05 10:53:32', '2022-10-05 10:53:32');

SET FOREIGN_KEY_CHECKS = 1;
