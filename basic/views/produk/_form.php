<?php

use yii\helpers\Html;
use yii\widgets\ActiveForm;
use yii\helpers\ArrayHelper;
use app\models\Kategori;
use app\models\Status;

/** @var yii\web\View $this */
/** @var app\models\Produk $model */
/** @var yii\widgets\ActiveForm $form */
?>

<div class="produk-form">

    <?php $form = ActiveForm::begin(); ?>

    <?= $form->field($model, 'id_produk')->textInput() ?>

    <?= $form->field($model, 'nama_produk')->textInput(['maxlength' => true]) ?>

    <?= $form->field($model, 'harga')->textInput(['type' => 'number']) ?>

    <?= $form->field($model, 'kategori_id')->dropDownList(
        ArrayHelper::map(Kategori::find()->all(), 'id_kategori', 'nama_kategori'),
        ['prompt' => '-- Pilih Kategori --']
    ) ?>

    <?= $form->field($model, 'status_id')->dropDownList(
        ArrayHelper::map(Status::find()->all(), 'id_status', 'nama_status'),
        ['prompt' => '-- Pilih Status --']
    ) ?>

    <div class="form-group">
        <?= Html::submitButton('Save', ['class' => 'btn btn-success']) ?>
        <?= Html::a('Cancel', ['index'], ['class' => 'btn btn-secondary']) ?>
    </div>

    <?php ActiveForm::end(); ?>

</div>
