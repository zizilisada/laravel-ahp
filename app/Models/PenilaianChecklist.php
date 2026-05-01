<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PenilaianChecklist extends Model
{
    protected $table = 'penilaian_checklist';
    protected $fillable = [
        'alternatif_id',
        'kriteria_kode',
        'kode_indikator',
        'tersedia'
    ];

    public function alternatif()
    {
        return $this->belongsTo(\App\Models\Alternatif::class, 'alternatif_id', 'id');
    }
}