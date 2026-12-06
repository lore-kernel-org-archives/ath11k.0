Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B15E60A2628
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WJ4FZ80R;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IJM5/9dp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eR8F4W3wZKD42mV2TPiRTyWYnXbwQ96l2CtFnmmbiDI=; b=WJ4FZ80RsMBtOH
	ZHlqxT5pMeWlhc/lJOddL1NuwUCkTzd+Ud91dxKdmcu9cE3C0IXZusOJc8n8axZ1pWlRV2g/kvzYp
	IBN+5xz57TI9Go08QNTsKkXWo0uJV+tPZM8jt9PIwYQmuRt56y+X+Bn9m9lsvBRwD841ziiZduGqH
	lWfk0i0ccA+QVJr6pM2ncuqYnvbQpMfppLGt896Iuv1b+KQ3NKMXELb6r48/9e1Fk1jXstn5sa+2V
	LhaVecaSOmEx7Rhz7X4uRSgsYrsS6FlHv1tmbECm/lcA0lTiHMucKxbV2P8oskOqVigxgWnKP/qS2
	H0M+fihrN0TC/YLlYZAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHi-00000004Bph-3D2Y;
	Sun, 06 Dec 2026 23:04:46 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHe-00000004BmZ-1cU9
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:44 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c554de631e7so100584966b.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598280; x=1797203080; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eR8F4W3wZKD42mV2TPiRTyWYnXbwQ96l2CtFnmmbiDI=;
        b=IJM5/9dpz8qEvIeEN8eOGGb0pQPorsBV9wCuvoB0pxruTDr/aEAXpeGzLO5JqGLD6J
         I07GQX55MbpTivqPcah5Mku+EwpcjBD0hDrC7/QPMupE2383bjeecPRdgBGfgrufNkDv
         ehaHivlmt8nd6WbllcOgFsQr/uug1qqAAUZapJPhsKgAixEy7S0tbNEuczsDKEWQrWeI
         pWt+YPqnjwB+vRlYfmEECsT25Ak82mtFtJaPLJ5NmPhSIfSE+glXb7T5IUbdS7XQuHbK
         c25ltjKC8RdwQ4A6Iv213PyizfjYk0Oyx1R14/r3/dEKUPalQ2F0tOWmk82cgp1D+0/Y
         tK7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598280; x=1797203080;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eR8F4W3wZKD42mV2TPiRTyWYnXbwQ96l2CtFnmmbiDI=;
        b=KcCq1Dc/1TKtYFoCLT9RGn22lnYcJ0mSR1KCUp1ZJn1tOWBRygSdws8GDBKff1W2jN
         708KXAtTrb90aAo4tqta0QeHQtNZb3p557AES/mgTe/JZypVFAN8enrHtAiuCOQbttui
         iutNwqFXVWxdzFvcSQETOohT1rRvhzV/A2D1lNq1yyD8mTZhRGfNkcK/h/5Uw6Xjf3GU
         muSITDeVjZWQCF63gD7uc3lGKQkCLrLEREYc+UMhWX7A93AJy9eerwhUR3l7NdxAtMRo
         cwIdYU9ZBSOXgJuLKGaZMc0XQiBtSt8APnBf4KpP8z7xyFvklfz5m34+fWeW/e3GWhbj
         OoOQ==
X-Gm-Message-State: APuU4Z+tpcUtjDEhFYHOXQyFY4tgL9f/QqzroWWmNi1BNbeVbMJQ4Q/R
	GJfxvItCHEb75PiAhTYuDik15dpFTsw2+0R4O7eJ1IVzk9x7uKn/NG2GhQJVXvnGXw==
X-Gm-Gg: AZFdTZdewxArwWNmlLa/M4mF6MixFrnnAi6vCtryOMwqAShW98BmcC/Ojb+tu7sfyOp
	2ujeZyRx2pEK1AqLXOYKZMCicG9Btmaxsypz0Z2jReqmRilb65gMlEwbmviUQo7ve4j7pBRBFZ1
	DiztYMHde5SH2F0gy6aYQ6w8W/yMU7yF5WPOaDlxyyIS7sRwNo2QLQ9EgppuWC/F0kmaSdzDbrp
	qGAHLusjYK1N8RvCVwKVnhH8yI2CetpijgsMpWf4UDvb7TiJ7mEbGT6nJR6X7wTd8zzQ8R+/Zh1
	s7xc6/ocwxJPLkC4lBtXTu3sbJI9z5eB7aJp/6zz9GW2DgOWo4m+5c975y/7JRdQGAxl+Na9iDs
	eC9kfr7+K2osFwrVKDLpHLTB1AbdINbBR7JW7NwP6WTNXtQ/Fyx9FrRfjtlZGY7mdxINXu7sdT3
	WuiVrwiw26u/8p9306m2/PrVlaseBgBEUASaRGaNGTY25wdkef17pckIHxHMRYcwwTkYumNfYFE
	zSWvdMnlaCbgrDfzwEEMmHdocwTezBI/ViXcCAlPZ1BpeerSmEIde9mmjmfX5bAM0kBnVGGR7lO
	Kn0SOUMNVEMco84rG66YFDJNO/WDSXWx//O0ZbuyKIVnQ4ZDjHX89Wp+KWv1wvCEz6GTnIHG6yB
	CMX3pPJUQaFA0G71ZqeUiaIiCgbEsZslTXX0zSI079s7jwBWZU51z0FTUdIhAGqq0sQHR5YjBpM
	TeKjbQkNa9cqTsdYVJ2d4xRPcZ4vZD/KB8pkCK9medxDMFTrcFSFRHpNd5JB9jur+UYHiDDCl0L
	1yPkslrLgHOnQnaSGtjXK1r19EBvP+c1ap8c0I8XD4WJ6Q1vDeX6gitSvgOyGPkJYd2oA3LS3xw
	5yued8Gzn53Ukz9B5mxuEG0dXHanWA0Stw22zAHxBzQ=
X-Received: by 2002:a17:907:2da5:b0:c52:76ec:9dde with SMTP id a640c23a62f3a-c5276ec9e81mr442338266b.34.1796598280242;
        Sun, 06 Dec 2026 15:04:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 01/13] wifi: ath11k: free the IRQs requested before a failure in PCI IRQ setup
Date: Mon,  7 Dec 2026 00:04:24 +0100
Message-ID: <20261206230436.620621-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150442_485069_FA2AE563 
X-CRM114-Status: GOOD (  16.14  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When ath11k_pcic_ext_irq_config() cannot get or request the IRQ of a
DP group, it frees the dummy netdevs of the groups set up so far but
not the IRQs it requested for them, and the NAPI it added stays
registered until free_netdev(). ath11k_pcic_config_irq() returns the
error without freeing the CE IRQs, and it returns a failure of the CE
loop the same way. Both callers, ath11k_pci_probe() and
ath11k_ahb_probe() for a hybrid bus device, then skip
ath11k_pcic_free_irq() on their error path, so the handlers stay
attached to the interrupt lines after the probe has failed.

Unwind what was set up, as commit 8ab38bbac022 ("wifi: ath11k: fix
resource leak on error in ext IRQ setup") did for the AHB IRQ setup:
free the IRQs and the NAPI of the failing group and of the groups
before it, with the IRQ count of the failing group cut to the IRQs it
requested, and the CE IRQs requested before a CE or DP failure.

Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Fixes: d4ecb90b3857 ("ath11k: enable DP interrupt setup for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/pcic.c | 36 +++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc6..b13858432c774 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -332,17 +332,33 @@ static void ath11k_pcic_free_ext_irq(struct ath11k_base *ab)
 	}
 }
 
-void ath11k_pcic_free_irq(struct ath11k_base *ab)
+static void ath11k_pcic_free_ext_irq_grp(struct ath11k_base *ab,
+					 struct ath11k_ext_irq_grp *irq_grp)
+{
+	int j;
+
+	for (j = 0; j < irq_grp->num_irq; j++)
+		free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
+
+	netif_napi_del(&irq_grp->napi);
+	free_netdev(irq_grp->napi_ndev);
+}
+
+static void ath11k_pcic_free_ce_irqs(struct ath11k_base *ab, int max_idx)
 {
 	int i, irq_idx;
 
-	for (i = 0; i < ab->hw_params.ce_count; i++) {
+	for (i = 0; i < max_idx; i++) {
 		if (ath11k_ce_get_attr_flags(ab, i) & CE_ATTR_DIS_INTR)
 			continue;
 		irq_idx = ATH11K_PCI_IRQ_CE0_OFFSET + i;
 		free_irq(ab->irq_num[irq_idx], &ab->ce.ce_pipe[i]);
 	}
+}
 
+void ath11k_pcic_free_irq(struct ath11k_base *ab)
+{
+	ath11k_pcic_free_ce_irqs(ab, ab->hw_params.ce_count);
 	ath11k_pcic_free_ext_irq(ab);
 }
 EXPORT_SYMBOL(ath11k_pcic_free_irq);
@@ -636,9 +652,11 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 			if (ret) {
 				ath11k_err(ab, "failed request irq %d: %d\n",
 					   vector, ret);
+				/* only the IRQs before this one are requested */
+				irq_grp->num_irq = j;
 				for (n = 0; n <= i; n++) {
 					irq_grp = &ab->ext_irq_grp[n];
-					free_netdev(irq_grp->napi_ndev);
+					ath11k_pcic_free_ext_irq_grp(ab, irq_grp);
 				}
 				return ret;
 			}
@@ -649,11 +667,12 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 	return 0;
 fail_irq:
 	/* i ->napi_ndev was properly allocated. Free it also */
+	irq_grp->num_irq = j;
 	i += 1;
 fail_allocate:
 	for (n = 0; n < i; n++) {
 		irq_grp = &ab->ext_irq_grp[n];
-		free_netdev(irq_grp->napi_ndev);
+		ath11k_pcic_free_ext_irq_grp(ab, irq_grp);
 	}
 	return ret;
 }
@@ -684,8 +703,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 
 		msi_data = (msi_data_idx % msi_data_count) + msi_irq_start;
 		irq = ath11k_pcic_get_msi_irq(ab, msi_data);
-		if (irq < 0)
+		if (irq < 0) {
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return irq;
+		}
 
 		ce_pipe = &ab->ce.ce_pipe[i];
 
@@ -698,6 +719,7 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 		if (ret) {
 			ath11k_err(ab, "failed to request irq %d: %d\n",
 				   irq_idx, ret);
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return ret;
 		}
 
@@ -708,8 +730,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 	}
 
 	ret = ath11k_pcic_ext_irq_config(ab);
-	if (ret)
+	if (ret) {
+		ath11k_pcic_free_ce_irqs(ab, ab->hw_params.ce_count);
 		return ret;
+	}
 
 	return 0;
 }
-- 
2.53.0


