<?php

namespace Database\Seeders;

use App\Models\Diagnosa;
use Illuminate\Database\Seeder;

class DiagnosaSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        Diagnosa::create(["kode" => "A01", "name" => "Demam Tifoid dan Paratifoid"]);
        Diagnosa::create(["kode" => "A01.0", "name" => "Demam Tifoid"]);
        Diagnosa::create(["kode" => "A04.8", "name" => "Other specified bacterial intestinal infections"]);
        Diagnosa::create(["kode" => "A09", "name" => "Diarrhoea and gastroenteritis of presumed infectious origin"]);
        Diagnosa::create(["kode" => "A15", "name" => "Respiratory tuberculosis, bacteriologically and histological"]);
        Diagnosa::create(["kode" => "A16", "name" => "Respiratory tuberculosis, not confirmed bacteriologically or"]);
        Diagnosa::create(["kode" => "A18.4", "name" => "Tuberculosis of skin and subcutaneous tissue"]);
        Diagnosa::create(["kode" => "A28", "name" => "Other zoonotic bacterial diseases, not elsewhere classified"]);
        Diagnosa::create(["kode" => "A49", "name" => "Bacterial infection of unspecified site"]);
        Diagnosa::create(["kode" => "A88.1", "name" => "Epidemic vertigo"]);
        Diagnosa::create(["kode" => "B02", "name" => "Herpes zoster"]);
        Diagnosa::create(["kode" => "B05", "name" => "Campak"]);
        Diagnosa::create(["kode" => "B30", "name" => "Viral conjunctivitis"]);
        Diagnosa::create(["kode" => "B35.6", "name" => "Tinea cruris"]);
        Diagnosa::create(["kode" => "B37", "name" => "Candidiasis"]);
        Diagnosa::create(["kode" => "B86", "name" => "Skabies"]);
        Diagnosa::create(["kode" => "C18", "name" => "Malignant neoplasm of colon"]);
        Diagnosa::create(["kode" => "C43", "name" => "Malignant melanoma of skin"]);
        Diagnosa::create(["kode" => "C51", "name" => "Malignant neoplasm of vulva"]);
        Diagnosa::create(["kode" => "C54", "name" => "Tumor ganas pada korpus rahim"]);
        Diagnosa::create(["kode" => "D17", "name" => "Benign lipomatous neoplasm"]);
        Diagnosa::create(["kode" => "D21", "name" => "Other benign neoplasms of connective and other soft tissue"]);
        Diagnosa::create(["kode" => "D25.9", "name" => "Leiomyoma of uterus, unspecified"]);
        Diagnosa::create(["kode" => "E04.0", "name" => "Nontoxic diffuse goitre"]);
        Diagnosa::create(["kode" => "E05", "name" => "Thyrotoxicosis [hyperthyroidism]"]);
        Diagnosa::create(["kode" => "E11", "name" => "Non-insulin-dependent diabetes mellitus"]);
        Diagnosa::create(["kode" => "E11.3", "name" => "Non-insulin-dependent diabetes mellitus with ophthalmic complications"]);
        Diagnosa::create(["kode" => "E11.6", "name" => "Non-insulin-dependent diabetes mellitus with other specified complications"]);
        Diagnosa::create(["kode" => "E78", "name" => "Disorders of lipoprotein metabolism and other lipidaemias"]);
        Diagnosa::create(["kode" => "E78.0", "name" => "Pure hypercholesterolaemia"]);
        Diagnosa::create(["kode" => "F06.4", "name" => "Organic anxiety disorder"]);
        Diagnosa::create(["kode" => "F20", "name" => "Schizophrenia"]);
        Diagnosa::create(["kode" => "F32", "name" => "Depressive episode"]);
        Diagnosa::create(["kode" => "F80", "name" => "Specific developmental disorders of speech and language"]);
        Diagnosa::create(["kode" => "G20", "name" => "Parkinsons disease"]);
        Diagnosa::create(["kode" => "G62", "name" => "Other polyneuropathies"]);
        Diagnosa::create(["kode" => "H04", "name" => "Disorders of lacrimal system"]);
        Diagnosa::create(["kode" => "H10", "name" => "Conjunctivitis"]);
        Diagnosa::create(["kode" => "H25", "name" => "Senile cataract"]);
        Diagnosa::create(["kode" => "H26", "name" => "katarak lainnya"]);
        Diagnosa::create(["kode" => "H35", "name" => "Other retinal disorders"]);
        Diagnosa::create(["kode" => "H40", "name" => "Glaucoma"]);
        Diagnosa::create(["kode" => "H46", "name" => "Optic neuritis"]);
        Diagnosa::create(["kode" => "H52.0", "name" => "Hypermetropia"]);
        Diagnosa::create(["kode" => "H52.1", "name" => "Myopia"]);
        Diagnosa::create(["kode" => "H52.2", "name" => "Astigmatism"]);
        Diagnosa::create(["kode" => "H52.6", "name" => "Other disorders of refraction"]);
        Diagnosa::create(["kode" => "H60", "name" => "Otitis externa"]);
        Diagnosa::create(["kode" => "H61.2", "name" => "Impacted cerumen"]);
        Diagnosa::create(["kode" => "H65", "name" => "Nonsuppurative otitis media"]);
        Diagnosa::create(["kode" => "H66.1", "name" => "Chronic tubotympanic suppurative otitis media"]);
        Diagnosa::create(["kode" => "H81.4", "name" => "Vertigo of central origin"]);
        Diagnosa::create(["kode" => "I10", "name" => "Hipertensi primer/essensial"]);
        Diagnosa::create(["kode" => "I11", "name" => "Hypertensive heart disease"]);
        Diagnosa::create(["kode" => "I25", "name" => "Chronic ischaemic heart disease"]);
        Diagnosa::create(["kode" => "I34", "name" => "Nonrheumatic mitral valve disorders"]);
        Diagnosa::create(["kode" => "I49", "name" => "Other cardiac arrhythmias"]);
        Diagnosa::create(["kode" => "I63", "name" => "Cerebral infarction"]);
        Diagnosa::create(["kode" => "I64", "name" => "Stroke, not specified as haemorrhage or infarction"]);
        Diagnosa::create(["kode" => "I84", "name" => "Haemorrhoids"]);
        Diagnosa::create(["kode" => "I86.1", "name" => "Scrotal varices"]);
        Diagnosa::create(["kode" => "I95", "name" => "Hypotension"]);
        Diagnosa::create(["kode" => "J00", "name" => "Nasofaringitis akut"]);
        Diagnosa::create(["kode" => "J02", "name" => "Acute pharyngitis"]);
        Diagnosa::create(["kode" => "J06", "name" => "Acute upper respiratory infections of multiple and unspecifi"]);
        Diagnosa::create(["kode" => "J06.9", "name" => "Infeksi saluran pernapasan akut atas (ISPA), tidak spesifik"]);
        Diagnosa::create(["kode" => "J44", "name" => "Other chronic obstructive pulmonary disease"]);
        Diagnosa::create(["kode" => "J45", "name" => "Asma"]);
        Diagnosa::create(["kode" => "K00.6", "name" => "Disturbances in tooth eruption"]);
        Diagnosa::create(["kode" => "K01.1", "name" => "Impacted teeth"]);
        Diagnosa::create(["kode" => "K02.0", "name" => "Caries limited to enamel"]);
        Diagnosa::create(["kode" => "K02.1", "name" => "Caries of dentine"]);
        Diagnosa::create(["kode" => "K04.0", "name" => "Pulpitis"]);
        Diagnosa::create(["kode" => "K04.1", "name" => "Necrosis of pulp"]);
        Diagnosa::create(["kode" => "K04.3", "name" => "Abnormal hard tissue formation in pulp"]);
        Diagnosa::create(["kode" => "K04.7", "name" => "Periapical abscess without sinus"]);
        Diagnosa::create(["kode" => "K05.0", "name" => "Acute gingivitis"]);
        Diagnosa::create(["kode" => "K06.0", "name" => "Gingival recession"]);
        Diagnosa::create(["kode" => "K07.2", "name" => "Anomalies of dental arch relationship"]);
        Diagnosa::create(["kode" => "K08.0", "name" => "Exfoliation of teeth due to systemic causes"]);
        Diagnosa::create(["kode" => "K08.1", "name" => "Loss of teeth due to accident, extraction or local periodont"]);
        Diagnosa::create(["kode" => "K08.3", "name" => "Retained dental root"]);
        Diagnosa::create(["kode" => "K12", "name" => "Stomatitis and related lesions"]);
        Diagnosa::create(["kode" => "K21", "name" => "Gastro-oesophageal reflux disease"]);
        Diagnosa::create(["kode" => "K29", "name" => "Gastritis and duodenitis"]);
        Diagnosa::create(["kode" => "K29.6", "name" => "Gastritis lainnya"]);
        Diagnosa::create(["kode" => "K30", "name" => "Dispepsia"]);
        Diagnosa::create(["kode" => "K59.0", "name" => "Constipation"]);
        Diagnosa::create(["kode" => "L01.1", "name" => "Impetiginization of other dermatoses"]);
        Diagnosa::create(["kode" => "L02", "name" => "Cutaneous abscess, furuncle and carbuncle"]);
        Diagnosa::create(["kode" => "L02.9", "name" => "Abses, Furunkel, Karbunkel Kutan"]);
        Diagnosa::create(["kode" => "L03", "name" => "Cellulitis"]);
        Diagnosa::create(["kode" => "L08.0", "name" => "Pyoderma"]);
        Diagnosa::create(["kode" => "L30", "name" => "Other dermatitis"]);
        Diagnosa::create(["kode" => "L50", "name" => "Biduran / Kaligata / Urtikaria"]);
        Diagnosa::create(["kode" => "L84", "name" => "Corns and callosities"]);
        Diagnosa::create(["kode" => "L97", "name" => "Ulcer of lower limb, not elsewhere classified"]);
        Diagnosa::create(["kode" => "L98", "name" => "Gangguan lain pada kulit dan jaringan sub kutan"]);
        Diagnosa::create(["kode" => "M10", "name" => "Gout"]);
        Diagnosa::create(["kode" => "M13", "name" => "Artritis lainnya"]);
        Diagnosa::create(["kode" => "M32", "name" => "Systemic lupus erythematosus"]);
        Diagnosa::create(["kode" => "M41", "name" => "Scoliosis"]);
        Diagnosa::create(["kode" => "M47", "name" => "Spondylosis"]);
        Diagnosa::create(["kode" => "M54.1", "name" => "Radiculopathy"]);
        Diagnosa::create(["kode" => "M54.5", "name" => "Low back pain"]);
        Diagnosa::create(["kode" => "M62", "name" => "Other disorders of muscle"]);
        Diagnosa::create(["kode" => "M71.0", "name" => "Abscess of bursa"]);
        Diagnosa::create(["kode" => "M75", "name" => "Shoulder lesions"]);
        Diagnosa::create(["kode" => "M79.1", "name" => "Myalgia"]);
        Diagnosa::create(["kode" => "M86", "name" => "Osteomyelitis"]);
        Diagnosa::create(["kode" => "N13.0", "name" => "Hydronephrosis with ureteropelvic junction obstruction"]);
        Diagnosa::create(["kode" => "N18", "name" => "Chronic renal failure"]);
        Diagnosa::create(["kode" => "N18.0", "name" => "End-stage renal disease"]);
        Diagnosa::create(["kode" => "N28.1", "name" => "Cyst of kidney, acquired"]);
        Diagnosa::create(["kode" => "N40", "name" => "Hyperplasia of prostate"]);
        Diagnosa::create(["kode" => "N60", "name" => "Benign mammary dysplasia"]);
        Diagnosa::create(["kode" => "N81", "name" => "Female genital prolapse"]);
        Diagnosa::create(["kode" => "Q90", "name" => "Downs syndrome"]);
        Diagnosa::create(["kode" => "R04.2", "name" => "Haemoptysis"]);
        Diagnosa::create(["kode" => "R50", "name" => "Demam yang tidak diketahui sebabnya"]);
        Diagnosa::create(["kode" => "R50.1", "name" => "Persistent fever"]);
        Diagnosa::create(["kode" => "R51", "name" => "Sakit kepala"]);
        Diagnosa::create(["kode" => "R53", "name" => "Malaise and fatigue"]);
        Diagnosa::create(["kode" => "S60", "name" => "Superficial injury of wrist and hand"]);
        Diagnosa::create(["kode" => "S83", "name" => "Dislocation, sprain and strain of joints and ligaments of kn"]);
        Diagnosa::create(["kode" => "S93", "name" => "Dislocation, sprain and strain of joints and ligaments at an"]);
        Diagnosa::create(["kode" => "Z00", "name" => "General examination and investigation of persons without com"]);
        Diagnosa::create(["kode" => "Z00.0", "name" => "Pemeriksaan Medis Umum"]);
        Diagnosa::create(["kode" => "Z01.2", "name" => "Dental examination"]);
        Diagnosa::create(["kode" => "Z03", "name" => "Medical observation and evaluation for suspected diseases an"]);
        Diagnosa::create(["kode" => "Z03.0", "name" => "Observation for suspected tuberculosis"]);
        Diagnosa::create(["kode" => "Z30", "name" => "Pengelolaan Kontrasepsi"]);
        Diagnosa::create(["kode" => "Z30.1", "name" => "Pemasangan alat kontrasepsi"]);
        Diagnosa::create(["kode" => "Z30.4", "name" => "Pengawasan penggunaan obat kontrasepsi"]);
        Diagnosa::create(["kode" => "Z30.5", "name" => "Pengawasan Pemakaian alat kontrasepsi"]);
        Diagnosa::create(["kode" => "Z48", "name" => "Other surgical follow-up care"]);

    }
}
