Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B00E60A380F
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8n/VKBJ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HDN76m4d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=; b=x8n/VKBJtilqMq
	/9le93qeu3oF6tu+A4SEiTXhQMhZbKeHbJZBESTqlWbrwxXSHRvD5ZkBjqlgEbediUt/SWTXFlSlw
	gHFSZKo4K0cwn8HilZrU2WZ5Y0JKg22pBJ5Ber3g6RM05mqHkJ1fK/tvz51at8nubleD3c8ubVyS4
	K4j48tF1q8MKz1fV+I7Fvq3qT/AcIU/ewnp3mohQAdrTVAod1kn//5NzAuf2ZO2VQC42cbWRa2x6c
	/COi6sRSToMVHy21Fxm9kQEdqmtJVHAzWLJonvx8AW3DqJNYp822QBGP3mTLbYWLA69QewhL9aoS2
	N0zy9zYU7i9Iqld2OLOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZi-00000002JPC-3g4V;
	Mon, 28 Dec 2026 13:15:42 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZd-00000002JJ4-3Z2D
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:40 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c5552e47aa3so700517266b.3
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463736; x=1799068536; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
        b=HDN76m4dRNZI0LTUhQOpPWcA7aU2xBKYxtlPawI277pFM1r3OpDsOIgnNnnoquuksC
         2RzPTE4+qfqyG0Tc2kcxT9AWBrRRmT4dsQe9A7VykGsagUqO3JpTvcCpOHgW/tEh7CD1
         mtfI2X3295peLUumjJuNLs+ufbR5VhgMtn5u5qHA8OUMVXP18t4SeqyPRy59YFSGmNT1
         kE2yGep6YO8IoYXTjHLGET03yIXQiIG+zuZ1zmu30mX9SevACw/ZbrNs4yZVs7pk/nOF
         KfDJofr29+wlag4dveXgpJQvwY3qAyn7KPXDRxqaW9pgvdLjxZtFdd8AKGsj3be6muwy
         qrRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463736; x=1799068536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gl5tDoZ3GOWfhO9+1Jf2a+zn4egYTZBQRm3yuTk2mAg=;
        b=0t2fYmw+AJRdCXTE2hF/JYYbibZlB3x/FjQ3IMyxT6IJ2sJsZHvspnv7WJnkSrrXFs
         m+fjm1b/Q6n9ME/pBhxIx9DGa4CgK4uXW9J4xJ+1+ZUtwPRehOuyDACPDT1PiRTWgeFv
         +jEqPfXVbG07gN3tWheupKD/tzaefAf6qvEnvdqEnrLVvXOpDsRAMbvtIRn9+74/k1IU
         3roEL/ZLcpn5MAOgTRwmWhsLoPjcK4NoU1tPHDQc7R/ciAoHBh+qJYfGWDXkIH8Y1AFO
         8NbDk5MHmMDaAJ2T8M5/ttWRksYeL67R+XiDYo58SgARkWj2IXLi0PyHYmA9NCuKZRFn
         4Afg==
X-Forwarded-Encrypted: i=1; AL+hErG1lGg+CxEGXHopnYmP2CL0uXt76KN5uZ9NOQBerZdA/+oT8n/WNfAF2OYyODNVTWBYPPh/Aks=@lists.infradead.org
X-Gm-Message-State: AB4q+uGuDAv9f5HAoaz8PegnesDszyB8zOaJMKof+Gv0c5QoH3KeHGEc
	z7Xdg4w2VSXCa1B9NcrgAV8/jiwAEMc2Q2ObwFPXQ1/PYhVYKszFIebDW5RwV1yugg==
X-Gm-Gg: AZFdTZcpAuQJoKje5j42wmxJhcqzv1Vr/UpbUPeFaoH3utv9eIJAsE5lyeJu9BcEi+q
	DfAoxqNq5P5LSM7k9WaNH6/FlCJF+g2aqzGWnH5QgVlaLF+Np2R/3CS6gG05Bt4vAB5xjuVn6dh
	pz5Ci7svi/qv1quvEIMZZQLR1HxlGCOFRIxWNjGAgzcOg/XjwW2WktwRqAg98KH7F1Qq2elhyPE
	UzTxNRnY4PosukGcVZQtq+L9mim3fkFwPJ6HmzoWqyaPkSy9iKKdHvNaqhfsB3INJyJOts07dkn
	HH9mQngCYnZjMIDZAqAN+i9o8PmAb0Mdu8Te3P6/99PT7LkdOAVPNIALsraepfz+6jN2JU8AkOj
	P91KKE2Q4BpSNSUEK08bE17PK7HYNarfEwYnnvmm7K3Eqm9/Or/zT0me/r5k7Id9iipDKszSGcj
	zZoNoH7vG5vgQ+VLVNMR0tB26/VzrFz8hJXukA8/gu+khYxffXy8atEGPsY5kWMhIAuU1ZpMsOp
	Vto43GsgaeaksQl9mGkBlPU8PfPTQScZRzigiDtDzzBhvOWMrC3J45mEl+ifNuG106xM/vuxMLN
	O85u40VES/H0PYfkKG74TEUGVW9zsePp9uCthnFo38F43Tu64jAlcAu5JcMCoPffZpkM3Mmwmub
	oepLVqYFH3I6KVsuNwA95bFWkqZNSwsr34h2negB//J1LoLGxBEI9C9psREGFayd0JoNHQjj7s3
	ydMi2ifLwwS/86KReCQpj1tKCn90Xyo0tvq/MrBAm5JPpYpk3rmkemxXQ++YKzpZ6iImaakbLWP
	rbaUfJ5Z55VrpokAMXW7MvAHGiecOTO0P0q2psfbSQpik8P3pAOca54gXn6J3ekVBXAwwf59anl
	edtJoNLxLVnOUTyXkS7q04exZ5s3DONtyA+pIBWeAX43ZFp4ADpVNpVuuYT72vI=
X-Received: by 2002:a17:907:9413:b0:c59:90ca:8a65 with SMTP id a640c23a62f3a-c59ea801c58mr1005529266b.12.1798463735919;
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 02/12] wifi: ath12k: keep the TX power over a restart
Date: Mon, 28 Dec 2026 14:15:22 +0100
Message-ID: <d2bdf363eb451508f58a431a698801bea49d4cd9.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051537_946349_5E6AD32A 
X-CRM114-Status: GOOD (  12.56  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver sends the TX power of the radio only when it differs from
the value it sent last. After a firmware restart the firmware is back
at its maximum, but the driver still has the old value and skips the
command when mac80211 adds the interfaces again. The radio then
transmits at the maximum the channel allows, whatever user space has
set.

Forget the value whenever the radio starts.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..1186379ee09a8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1041,8 +1041,6 @@ static void ath12k_pdev_caps_update(struct ath12k *ar)
 	 */
 	ar->min_tx_power = 0;
 
-	ar->txpower_limit_2g = ar->max_tx_power;
-	ar->txpower_limit_5g = ar->max_tx_power;
 	ar->txpower_scale = WMI_HOST_TP_SCALE_MAX;
 }
 
@@ -10026,6 +10024,8 @@ static int ath12k_mac_start(struct ath12k *ar)
 		goto err;
 	}
 
+	ar->txpower_limit_2g = 0;
+	ar->txpower_limit_5g = 0;
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
 	ar->num_peers = 0;
-- 
2.53.0


