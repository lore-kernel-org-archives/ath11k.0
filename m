Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C19606A680
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 06:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dMw4KxFe;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=z+AG6+At
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/Myxu/QCNlCEwDJ1fSndX45kC9ciT+ICtzBmPgKV8yQ=; b=dMw4KxFe4hHVak
	80eqpgdJRebD9AfBnlPeajAp54OQfw4+NQndhW5/VxhXjGnAc7Kf2Vm/fC3Jid91DBVmoFPpHYFhl
	GRKysYkAE+97TGpW/rP6Xw6zDgdLZK8wI71uHDq1PJWsPQP0d0mGdFkBue7Htz4m+RP/xmU18mZPA
	ALM/LNLKSZUJ/Eu2N5CYpbWfpvJPS5tXNkeQQV+Bc8qbU5ZiCDHf7/034nQg7SgyES5EdDTPpkQAh
	G+3OfDaZnDvsCC8ZDjbg3beLZW3kcBNP2zB3/YAqqJuKfUaUN5EeFG5+YaXH8ol58+96V9kWyy5zl
	1XW+8Ku0Ksom+oO79+JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUE-000000048Ff-1aIC;
	Sat, 19 Dec 2026 06:00:06 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenU9-000000048CT-2QEz
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:04 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c50aaad19fbso308714766b.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660000; x=1798264800; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Myxu/QCNlCEwDJ1fSndX45kC9ciT+ICtzBmPgKV8yQ=;
        b=z+AG6+AtKs+6lyxEjjfUHmnHowFGVd1Z6SxOoF9Dy9HDjR7Z9g+kmbfJ1BcH3uxTly
         sCr0FESSf5nui3BBjDshtIhEVVsQI3I3QYeSh93LKJo47R5q96sykZVaFYSB1DSOQJU6
         3mhvk2MvviIlu8xkFytQcwLpqCEIJgB0KH3iahfZWyjT/10TSmGT3897oUD+4uxutbxU
         vSxncr4zcwv+rQUf6MeihDpXbBJW27ljlGpuMcnitbLrh4TIj1vrx0MMKnPmVIk8Vcp+
         P9oq0873R02F+LsmlZc935OhWfi0epkzOds9BMpAbYZ8il1pC+MrRxxiE1olls+k90iJ
         dBkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660000; x=1798264800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Myxu/QCNlCEwDJ1fSndX45kC9ciT+ICtzBmPgKV8yQ=;
        b=SvIc2ygtSjhvBs65QtzT3lA7T3WpMeYx5yZSnxPxUuESw2B75qOCH3ARMhfJRI+i0S
         nP8gJzbFWJLQgMIktoGznukFGPxwImWzzlGjGm8UpLMnH5Sg9NfDz4I1pOz8eh6T7hkL
         jBZXckx1rhcCP82XbQFh+oQymb4H8piRW+S6FURH2sMYI8hR7NSG552trikzH5GObCu1
         n4FoeIYOQ42fZBkTWK5LPG2CP/wf6R5gBxGGLBQTMC8YQJBHAgtixHdlau/YGh7rzcqd
         BWpL6baRJ3zJ0EnG0B27s5ROVAGL00XdVZOtTNLVD4pjxnt4pwFC8XMv2D+N3HyjHNhy
         6VGA==
X-Gm-Message-State: AB4q+uG0bC6saKJvU2X7qXTD4Th4PiYm2DwzcIXsbL9QDvopjVB8rIwg
	jOdNR/v/PEVVZMyMLrTOQNTPLDdBivnNlH5xTpNLyrD+pwmJRzZzYlMjQAdGdRhaew==
X-Gm-Gg: AZFdTZckQdX8kFWfxqyE2FLw1+pMft4wmuGu0FOTp+4YVO9XohdgnAIotNrUz3k0VYp
	LwznIbMugqTNuAXAK1U9dDgrn5LWiDpiekjYaLfhkXZ4rfO9f7PRW6EBIaIQ6BnYpWTdzZ3OWS3
	3Zbym98bIhwy5BXxmYPiKQxW5Bgv2QN2vLkCOPEEh9pyeHuYibb+IMX6XM65vgrqLFIC54ojygh
	goBNBYKsucHIRAauRQdkVYLbqjZoSdXgZUepWcMEbMr3h1BuaLOl5TVz7yDOlI+fOsTO7EBimpZ
	DRsDWwWQv/GX6azjN3kW+3GC8JMmjuSYSTspvdWVnVpn0i/Qv59ITtfOuIklb63dLJPBxaevYAE
	GWSJTFO8vB3V1/ll5nFAnVQPj1LqsfpCWWCEMFKHLq00B3cYycno8quROYshd9lubPw2iFAVinw
	Iq7/xDpEVkF6pk9LEWtcm6jTJRbbUriqiIhOgvxew7Y+0T/z5Opiak4psrQ95fAXa7KcwlCeFAp
	dPKH1yS5IuVwJMEW0uStDXrhwFZa0I803dmTTPNR/0Bg4PO+cgkjlWAqjcpLsq0aiQ00qglRpcq
	bFSy7ywmNLnJiewovTEcR0Z+oVPeHnhgIkZwj16kmL9nQPYvFkVlw6naWxL3hYqhpzVgJKRIjT4
	D7ltvGrECusDdxUeUswzm+wc/ZK/94ZwP1jJKFC0FU3Xii1GI1mchhr91wEbApyCVhugPaXuYGq
	GzN9aWjSQtpQoEaYf32UTqhkc98UrzXnZvmSc5aV9cJ63GG0g7juRbwY5A1Fy6ALtekAtHvCIt8
	2pnVy0sf/uf+9iphk72BQbfDYbmunduHvkgUIJxzRe9d4HWiJheKkrItAQG0rE8/Bxwy00Hr4K/
	O0qwvSUv1wAEq3xJSK61S6SaZkhakWJuLQ==
X-Received: by 2002:a17:907:9624:b0:c54:e209:58bd with SMTP id a640c23a62f3a-c599c7a5b3emr24863466b.48.1797659999506;
        Fri, 18 Dec 2026 21:59:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.21.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:59:59 -0800 (PST)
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
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 01/15] wifi: ath11k: free the IRQs requested before a failure in PCI IRQ setup
Date: Sat, 19 Dec 2026 06:59:42 +0100
Message-ID: <20261219055956.3803827-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220002_589540_D4D553B4 
X-CRM114-Status: GOOD (  23.70  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When ath11k_pcic_ext_irq_config() cannot get or request the IRQ of a DP
group, it frees the dummy netdevs of the groups set up so far but not
the IRQs it requested for them, and the NAPI it added stays registered
until free_netdev(). ath11k_pcic_config_irq() returns the error without
freeing the CE IRQs, and it returns a failure of the CE loop the same
way. Both callers, ath11k_pci_probe() and ath11k_ahb_probe() for a
hybrid bus device, then skip ath11k_pcic_free_irq() on their error path,
so the handlers stay attached to the interrupt lines after the probe has
failed.

Unwind what was set up, as commit 8ab38bbac022 ("wifi: ath11k: fix
resource leak on error in ext IRQ setup") did for the AHB IRQ setup:
free the IRQs and the NAPI of the failing group and of the groups before
it, with the IRQ count of the failing group cut to the IRQs it
requested, and the CE IRQs requested before a CE or DP failure.

With a single MSI vector, ath11k_pci_probe() sets the affinity hint of
that vector before the IRQs are requested, and __free_irq() warns when
it frees an IRQ whose hint is still set. Apply the CPU0 affinity before
the IRQs are requested and set the hint once they are. As
irq_set_affinity_and_hint() did, go on when the MSI controller cannot
set the affinity: the vector then cannot move to another CPU either.

Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Fixes: d4ecb90b3857 ("ath11k: enable DP interrupt setup for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: set the affinity hint only after the IRQs are requested, as
    __free_irq() warns on an IRQ whose hint is set; reuse one helper to
    free a DP group (Sashiko). An affinity failure no longer fails probe.

 drivers/net/wireless/ath/ath11k/pci.c  | 27 ++++++++------
 drivers/net/wireless/ath/ath11k/pcic.c | 50 ++++++++++++++++----------
 2 files changed, 48 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index a163168f36176..2668472fda192 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -943,7 +943,7 @@ static int ath11k_pci_set_irq_affinity_hint(struct ath11k_pci *ab_pci,
 	if (test_bit(ATH11K_FLAG_MULTI_MSI_VECTORS, &ab_pci->ab->dev_flags))
 		return 0;
 
-	return irq_set_affinity_and_hint(ab_pci->pdev->irq, m);
+	return irq_update_affinity_hint(ab_pci->pdev->irq, m);
 }
 
 static int ath11k_pci_probe(struct pci_dev *pdev,
@@ -1096,16 +1096,20 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 	if (ret)
 		goto err_pci_disable_msi;
 
-	ret = ath11k_pci_set_irq_affinity_hint(ab_pci, cpumask_of(0));
-	if (ret) {
-		ath11k_err(ab, "failed to set irq affinity %d\n", ret);
-		goto err_pci_disable_msi;
-	}
+	/* The single MSI vector goes to CPU0 before request_irq(), see
+	 * ath11k_pci_config_msi_data() below. Its affinity hint is set once
+	 * the IRQs are requested, as __free_irq() in their unwind wants none.
+	 * As with irq_set_affinity_and_hint() before, an MSI controller that
+	 * cannot set the affinity fails this, and the vector stays where it
+	 * is: it cannot move to another CPU either.
+	 */
+	if (!test_bit(ATH11K_FLAG_MULTI_MSI_VECTORS, &ab->dev_flags))
+		irq_set_affinity(pdev->irq, cpumask_of(0));
 
 	ret = ath11k_mhi_register(ab_pci);
 	if (ret) {
 		ath11k_err(ab, "failed to register mhi: %d\n", ret);
-		goto err_irq_affinity_cleanup;
+		goto err_pci_disable_msi;
 	}
 
 	ret = ath11k_hal_srng_init(ab);
@@ -1126,6 +1130,12 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 		goto err_ce_free;
 	}
 
+	ret = ath11k_pci_set_irq_affinity_hint(ab_pci, cpumask_of(0));
+	if (ret) {
+		ath11k_err(ab, "failed to set irq affinity hint %d\n", ret);
+		goto err_free_irq;
+	}
+
 	/* kernel may allocate a dummy vector before request_irq and
 	 * then allocate a real vector when request_irq is called.
 	 * So get msi_data here again to avoid spurious interrupt
@@ -1159,9 +1169,6 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 err_mhi_unregister:
 	ath11k_mhi_unregister(ab_pci);
 
-err_irq_affinity_cleanup:
-	ath11k_pci_set_irq_affinity_hint(ab_pci, NULL);
-
 err_pci_disable_msi:
 	ath11k_pci_free_msi(ab_pci);
 
diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc6..b3f6bb5d24e67 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -317,32 +317,41 @@ void ath11k_pcic_get_ce_msi_idx(struct ath11k_base *ab, u32 ce_id, u32 *msi_idx)
 }
 EXPORT_SYMBOL(ath11k_pcic_get_ce_msi_idx);
 
-static void ath11k_pcic_free_ext_irq(struct ath11k_base *ab)
+static void ath11k_pcic_free_ext_irq_grp(struct ath11k_base *ab,
+					 struct ath11k_ext_irq_grp *irq_grp)
 {
-	int i, j;
+	int j;
 
-	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++) {
-		struct ath11k_ext_irq_grp *irq_grp = &ab->ext_irq_grp[i];
+	for (j = 0; j < irq_grp->num_irq; j++)
+		free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
 
-		for (j = 0; j < irq_grp->num_irq; j++)
-			free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
+	netif_napi_del(&irq_grp->napi);
+	free_netdev(irq_grp->napi_ndev);
+}
 
-		netif_napi_del(&irq_grp->napi);
-		free_netdev(irq_grp->napi_ndev);
-	}
+static void ath11k_pcic_free_ext_irq(struct ath11k_base *ab)
+{
+	int i;
+
+	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++)
+		ath11k_pcic_free_ext_irq_grp(ab, &ab->ext_irq_grp[i]);
 }
 
-void ath11k_pcic_free_irq(struct ath11k_base *ab)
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
@@ -636,11 +645,7 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 			if (ret) {
 				ath11k_err(ab, "failed request irq %d: %d\n",
 					   vector, ret);
-				for (n = 0; n <= i; n++) {
-					irq_grp = &ab->ext_irq_grp[n];
-					free_netdev(irq_grp->napi_ndev);
-				}
-				return ret;
+				goto fail_irq;
 			}
 		}
 		ath11k_pcic_ext_grp_disable(irq_grp);
@@ -649,11 +654,13 @@ static int ath11k_pcic_ext_irq_config(struct ath11k_base *ab)
 	return 0;
 fail_irq:
 	/* i ->napi_ndev was properly allocated. Free it also */
+	/* the IRQs from j on are not requested */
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
@@ -684,8 +691,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 
 		msi_data = (msi_data_idx % msi_data_count) + msi_irq_start;
 		irq = ath11k_pcic_get_msi_irq(ab, msi_data);
-		if (irq < 0)
+		if (irq < 0) {
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return irq;
+		}
 
 		ce_pipe = &ab->ce.ce_pipe[i];
 
@@ -698,6 +707,7 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
 		if (ret) {
 			ath11k_err(ab, "failed to request irq %d: %d\n",
 				   irq_idx, ret);
+			ath11k_pcic_free_ce_irqs(ab, i);
 			return ret;
 		}
 
@@ -708,8 +718,10 @@ int ath11k_pcic_config_irq(struct ath11k_base *ab)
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


