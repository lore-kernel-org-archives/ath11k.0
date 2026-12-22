Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56F6606A689
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NdD/japS;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Yho8fvx6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JZRWEuD1R0HfHI5vQ6aG/+2w1RlV/Zh6enxLg3twXsc=; b=NdD/japSmTaZXC
	+j1Vg1V7iZP8QSYDET+Vyo9jrxwFfR4OHDofpw6pUQHEYnGyOqKWzU+goM52j0LzBB0pdSsP0PrOG
	2gO8nLb4TbNFAsmUFuHtZ4hxWyjDj+yus+ZEAoxtPBCPllHyvsArCRUeyLj6RLB9F90wMbFfhiR52
	n1ucPoDz07tYK3lTm1SfmjQoGH2AXDriUyEcTfxxsPLagdfXzU8iXyGaR8vFXcxcOWwACDPdk4iSR
	7wtlKLY4lXnsL9f/5Pv1HQL6ZU0UXfKZtOXbTdMKFOdgWGyEO498JaAY1XhYJs3EEdky/ShhqEQ0Y
	I+zg70E/Jr9rYPlYEbAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pA-0000000Bel0-2ID3;
	Tue, 22 Dec 2026 21:55:12 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7p7-0000000BehQ-3qvx
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:11 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1452815a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976508; x=1798581308; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZRWEuD1R0HfHI5vQ6aG/+2w1RlV/Zh6enxLg3twXsc=;
        b=Yho8fvx6IMmgiLrQIr76xPfMUZ8TuvejmO9zlaEWN65oULshDKt4VKepPUWsdL04z0
         6he36IArSLhRaehQOhCJIvGKxhDIXmeDDnVH3dwIy+fkRtrvzxHmIK+eYzxOH+e05bPc
         T0ZFDL0i+Je+opTHFmxB+bJkjLE0sr5C/nsqzyt4LwYS5BqrNUCRGzZ5SXW5CEaUgZyY
         0XrklU7w71FltsJ3saL+RNjlwyoPxXtjb9Q7YnpfOdQrCg3PByuS9hG9y7XIwcuD24Lr
         WDAT8UUjcD99ZI3hLrmKl8UHx73jX9rAm4HwduaOcV7u2lbe9n9G4lsx6q1GJA0t0uPc
         HyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976508; x=1798581308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JZRWEuD1R0HfHI5vQ6aG/+2w1RlV/Zh6enxLg3twXsc=;
        b=kxw64kOCXPKxFMQpaRYfuZ7uqduoIbO2o8im10lWYQ0nvEKZzT6aG5NnsPpuh78o9H
         avqpgk4Vz7cRggbUgEJJrAWL/KVpRrmgSs5pqIqZ8VcXsdwlK09kdn3uYuZ4vYQPj7hv
         paDy5cRWfA2CRn1eSsJ6LuOd8oI1V/27dVX26Lro2SAOrNnZpCg3zO/3WDHfIRTH4HPx
         Z+bLfh7TOy8zDwpRWcP51kzxCq7r313FCBQbBDSMIN4wtLBMHHNvK//lgLwflJkhCtXP
         IBWFrb9GH8L6QT5CdnfT+E+iozf2LRJcU5nXUMfa+rDan7VEHfr8BMnCWRKlOQdOyrLU
         rsnw==
X-Gm-Message-State: AB4q+uGo6geEFL+xKwaLlKPZLUkosiai3oPrYs1Ptgbjdwd4gcnEUSBg
	nrxXtsiSlfhi1zClVfIiqHyBsvVMus1DazY+YVPPggAPF9bVafHCEPC+D9oCbwpu9g==
X-Gm-Gg: AZFdTZd7oCtw2nLOdgsMM3wf7BB34XRGl5q5QR0XffJOP+yuc8LS7CBs7KxwfAgOg0z
	bYfqbp8IaaKZpL6E+vDNlHxCmqwPjKwI2jir5uJBsiQwxmeOglb02QHG5LAmvxEzCfFMIhHQaZG
	HERwncddLk4zJr0MyK20RKfuqrYlq3HVYqsz/ggspwIlfWiK21a1s50pU/MIdPwgwdfCK8tE+46
	hydTdGYujxeMjmEWSLr4jCwym2Cn4x9WLZvJ6qQRaMRk/FCBPOnfbCX15Tm5JADH3OJx1CU7vm2
	Ym3gfxGKDUyhc3tz8+FfdEMN3qrSgeUPKvDX3tNXh9DMDJHVr+pxdWU0L2bc5NzD37QTnB3F5LH
	gr87d7crFNadCHQYRh9y3Z7vWNXut53+yf/epfpI7b7A2rIZ6YK+F2DV88fQ3cuxph/WCRC+GjO
	VPo3yFYsh7cG9OlH9blM526MdsOgYx+9vN+cAXtbRQw35v4kNSNhSl5mRpyqJx2MvM0bish9SnF
	6EpuWHYvosPTgSer01cnKWXAMfZ3Gz/vmyqm25VRg37T3nRDgtoJ7EET/hAoy+0kjCNFzUNPq5j
	b3gudCj2PE8Qpiv2km3fl/1Y7vw7yR+Y2Id2tUKZ/sP91u+C7d9BwQQVIzhZ2NNXczlO1u2Vm8k
	zfWC2UNbMGI253sP6tYXHXQus7/Fn0wK8v1ZRIFIVARkvZ83gzgbMVIaNlWFhs4UlOBENFJxr/p
	QgpgSxw3t0y/AQB2GrV5hji5YUuXg8u77hfxMcCvU/Ltdh4WO/nU3RhXcZxRS0PoYQ8zLLUzX05
	ienwS0HZc4TUX4x8oFAkrBKUL0XMjBi0GbncSNxriK8J8pxA8X4fmsUooy0FaHWr1oib34Psi3o
	5uDbFiexuEkglCtm1f+91q75gz7H/Lk=
X-Received: by 2002:a05:6402:4145:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6d2ffabd41cmr2124609a12.21.1797976508021;
        Tue, 22 Dec 2026 13:55:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 04/15] wifi: ath11k: clear CRASH_FLUSH only after recovery rebuilds the rings
Date: Tue, 22 Dec 2026 22:54:46 +0100
Message-ID: <20261222215457.2646267-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135509_984202_5ECAD819 
X-CRM114-Status: GOOD (  11.56  )
X-Spam-Score: -2.1 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_core_reconfigure_on_crash() clears ATH11K_FLAG_CRASH_FLUSH right
after ath11k_hal_srng_clear() zeroes the rings, but
ath11k_ce_init_pipes() and ath11k_dp_alloc() rebuild them only later. A
WMI command sent in between passes the CRASH_FLUSH check in
ath11k_ce_send() and dereferences the NULL tail pointer of the cleared
ring:

  Unable to handle kernel read from unreadable memory at virtual address 0
  pc : ath11k_hal_srng_access_begin+0xc/0x60 [ath11k]
  lr : ath11k_ce_send+0x114/0x350 [ath11k]
  Call trace:
   ath11k_hal_srng_access_begin+0xc/0x60 [ath11k] (P)
   ath11k_htc_send+0x188/0x3c8 [ath11k]
   ath11k_wmi_cmd_send+0xc8/0x2f4 [ath11k]
   ath11k_wmi_send_peer_create_cmd+0x78/0xe0 [ath11k]
   ath11k_peer_create+0x138/0x500 [ath11k]

Clear the flag once the rings are rebuilt, before ath11k_core_start()
sends the first HTC message.

If ath11k_core_start() or ath11k_core_pdev_create() then fails, the error
path frees the data path rings with the flag clear. The stations stay in
ab->peers, so removing one later, or removing the driver, makes
ath11k_dp_tx_send_reo_cmd() write a REO command into the freed REO
command ring. Set the flag again before ath11k_dp_free().

On targets that do not restart the firmware after the cold boot
calibration, the QMI FW_READY handler clears the flag as well, also
during a recovery. FW_READY follows the firmware start, so it arrives
while the restart work is still rebuilding the rings. Clear the flag
there only on the first boot, before that handler starts the firmware
itself.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 5 +++--
 drivers/net/wireless/ath/ath11k/qmi.c  | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index e29857a503b1d..844199edda2d2 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2299,6 +2299,8 @@ int ath11k_core_qmi_firmware_ready(struct ath11k_base *ab)
 		goto err_firmware_stop;
 	}
 
+	clear_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
+
 	if (ath11k_frame_mode == ATH11K_HW_TXRX_RAW)
 		set_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags);
 
@@ -2324,6 +2326,7 @@ int ath11k_core_qmi_firmware_ready(struct ath11k_base *ab)
 	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
 		ath11k_mac_destroy(ab);
 err_dp_free:
+	set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 	ath11k_dp_free(ab);
 	mutex_unlock(&ab->core_lock);
 err_firmware_stop:
@@ -2355,8 +2358,6 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 
 	ab->free_vdev_map = (1LL << (ab->num_radios * TARGET_NUM_VDEVS(ab))) - 1;
 
-	clear_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
-
 	ret = ath11k_core_qmi_firmware_ready(ab);
 	if (ret)
 		return ret;
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b9579..a176e6498ec92 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3291,10 +3291,10 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 			if (ab->hw_params.cbcal_restart_fw)
 				break;
 
-			clear_bit(ATH11K_FLAG_CRASH_FLUSH,
-				  &ab->dev_flags);
 			clear_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 			if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags)) {
+				clear_bit(ATH11K_FLAG_CRASH_FLUSH,
+					  &ab->dev_flags);
 				ret = ath11k_core_qmi_firmware_ready(ab);
 				if (ret) {
 					set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
-- 
2.53.0


