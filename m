Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0BF606A688
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 21:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sus1IwEv;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jp1uRZto
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tD7ocdrvG49dC/Yp9xOb8aGCgcMbQYuzV7Qe9nP1+lM=; b=Sus1IwEv2hvCGA
	Ce7k1H39DadNMJ7p1Ej3fwwsNNmwcI2uPKvB/oWylKRsqCEmn/ghOKG42kyuR6nTZMc+c+iqgHu3o
	xKzCjwQihiwnTtJhNYqcS5g3O3ajpu0ipf1JvdVcKfUdPkWrdFvUEmr4dvlLZxut4zmc/1LaYL/je
	gPx9e/WVozHOvXJeMiUjKcKriSo6eEkqHsEu+RLv7m+MRQwTYJp2/MIwe+BNInTt6jxUP+asvJeJx
	JJSdTeoAbG5TC5o7PgrwJ5EfZRQJHHjo4X+LRZJzMSH+zGV9ijnyl/IdLzFKZnXR0NrzZtxN9j8e6
	A0R1k74P6Fz3qsAvJKOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pC-0000000Benf-2zDp;
	Tue, 22 Dec 2026 21:55:14 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7pA-0000000BekG-2sRl
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 21:55:13 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so1293351a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 13:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976511; x=1798581311; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tD7ocdrvG49dC/Yp9xOb8aGCgcMbQYuzV7Qe9nP1+lM=;
        b=jp1uRZtoHrp/tI5v0sWmwzh4G887OGSs4yHEDWOBZWuL6suTOE7ksO7uvxZ+DhkDsN
         CDF1+BEyHx16NaQXXOLM26bKZd816fZZBo9mEU2DGtpbjmKgRKM84CJpIVdUPur3n6BT
         aZVqNhZE4JiQzLU0dSVN5paGQJk/6iFOveG/GUVQwIITGGESXotPxPSrCdsEj4iIrWR9
         GZBp9vsQnD0ovL30IDyGRLwShzaI160MWomSEEMLjMf6nWL10WLbvEPLkhHzEzIbo5EE
         Z56bVMYBmYT9eB451XAgzkNSqtY5DhvfjsWPy3woYslZTNQJYpzVNkI4Gm0W3CILOD/F
         SVsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976511; x=1798581311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tD7ocdrvG49dC/Yp9xOb8aGCgcMbQYuzV7Qe9nP1+lM=;
        b=U9XXFuvQ7jI+F1moBvMw5rlsKwd1QbUnrCj6Yg/HNg+mAGPZBnv0LSDQYU/oEH6IKS
         a5+mWExdjxAtagShxcDd4tteeL+se8kgm+MRKj05lySbQi+XK1t1erGqfS0JSb47IfeD
         98S1vZ/H/9Uti3trFPG9KKznYvZaiPG5/BpqWYFSW+OPB6cGexOFdcefUr6Rycp/B4vP
         9g6MX+Bh+VKcF6+FKOdsWrv5lSvzBYB27EJVA/vrvFwNLgEg2M3efcXaIDBZlHAXeZxz
         5sCvrPjO1jDXh0d+fsZNicZ8ddTc560eLCGQOCPcvctxVk1myWgRGa31eXSNSgA73OvP
         +t+g==
X-Gm-Message-State: AB4q+uFrpLkpO3RoeRV/4jst09qwhTn3oBSEk9NSoGXKZ21yKpsKmV9S
	/mBIBk2xrs1WjbJeGdXLcj4592LRv0BLlME3y6NWNhvCi8pOLid7ToanWfEDxagRGQ==
X-Gm-Gg: AZFdTZceWuQ6fIy2ikqOVWau6d7H1EWyGO0s0fvG5QNtWMyohqqwuYzN2M3hx7JrazR
	EYbvgnzqaimSzYZCh1ktSIi+UTyTs2Kvru9QKVZ3cZ4H8uiQ1m+XU9BLzIq/yrtuWV4hownN6ww
	tfzBX7n/c3OdNX7JO2uoteeL8+/MYVj3ZrMgfOJGRldQziv9HI/xEEIhTaeZd3q6Fxl6CcLs0Aa
	5AESG+0XCPzZxEuA9+N8OvLSKSs1o9Idm57qXggn2gnpnElOfC69TRDhBZmUr7yBp5f61vKFYsS
	MOkUk8WMIsMGCFVr7U/0SW20Q3DV+E+BjZUGJhZcTHMHb93cUZWGds30VtPHKkvpilrI993naoK
	G3o6EQgsXPpNgoyasogwb4fyf9ibWWrTg3ZrM3tKhsgHNJ8w+GQC/ChtFOQGMoiDEXxkzA2jwC+
	j3yNf3qqNbRT1stBZ7ZQOZUFjmyx+e6qCC8an+PLH8YfvtcAIYPabocB5x7bFHObPsr2qG+qhH5
	P7oj0tJR0Vbmfi+G2V9WlPfHDcPiGjfkKhXC6fP1rXHCc1l+Q/GcCgKcrNJqqvYkD9zjSOWEpXO
	AjHfzQHgwjFBFck1Hy0uo5dZ8pTvO6SmEo4NSWRAksVDLUoomqxGfwSigO0jfzcpSGlL1bmCBH+
	he7MC23IncI5t1Gv2T5fuL6oBj0qw9ScU55ThhnsFdm3etJLf+rOpvdi9YIVP9tI/UO94EfoRwF
	XBMRe/9HGNaRSeDPWH2jjiqB7xGY4pNWQwMM0uw8QEnN0BnVyP5er/mitWcEwKcJhnrezUw5DcR
	2TjouuyzqUFqSB+8iP8fVwIsidanjKq/KNlzBD1qJMWrp6B05QN46zoGBK8lcSueYxrnCJnwHwc
	fkoSmRtnr6Pdam6cdGEX0zD1bjUBNjs=
X-Received: by 2002:a05:6402:e02:b0:6d2:398c:34d1 with SMTP id 4fb4d7f45d1cf-6d2ff4ef84emr2044860a12.16.1797976511044;
        Tue, 22 Dec 2026 13:55:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:10 -0800 (PST)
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
Subject: [PATCH ath-next v5 06/15] wifi: ath11k: don't disable ext IRQs twice
Date: Tue, 22 Dec 2026 22:54:48 +0100
Message-ID: <20261222215457.2646267-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_135512_752463_2BF2D758 
X-CRM114-Status: GOOD (  16.54  )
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

From: Florian Maurer <fmaurer@disroot.org>

ath11k_core_reconfigure_on_crash() disables the IRQs at the start of
every firmware recovery and ath11k_core_qmi_firmware_ready() enables
them again at its end. If a recovery fails, they stay disabled. The
next recovery disables them again, so the disable depth of the ext
IRQs goes to two and the single enable_irq() leaves them masked. The
DP rings would then not be serviced after an otherwise successful
recovery.

This is the same kind of imbalance as the one fixed for suspend/resume
by commit e56c9d429ba0 ("wifi: ath11k: fix unbalanced IRQ enable/disable
during suspend/resume"), but caused by a failed recovery.

NAPI already handles this: it is only disabled if it is enabled. The
ext IRQs are only enabled together with NAPI, so only disable them if
NAPI is enabled as well. The pcic ext IRQ code has the same pattern, so
change it there too. The PCI CE IRQs (ath11k_pcic_ce_irqs_disable())
can have the same imbalance after a failed recovery; they are not
changed here. The AHB CE IRQs are not affected, as they are enabled
and disabled through register bits without a disable depth.

On IPQ8074 (AHB) this shows up when a failed recovery (forced with a
test patch) is followed by another firmware crash: the recovery reports
success, but TX completions stop, TX fails with "failed to transmit
frame -12" and the firmware asserts again repeatedly. With this change
the same sequence recovered 3 out of 3 times.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: f7a74e131d3f ("wifi: ath11k: disable interrupts during firmware crash recovery")
Signed-off-by: Florian Maurer <fmaurer@disroot.org>
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c  | 4 ++--
 drivers/net/wireless/ath/ath11k/pcic.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..3ff7d5f27f5ea 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -235,9 +235,9 @@ static void __ath11k_ahb_ext_irq_disable(struct ath11k_base *ab)
 	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++) {
 		struct ath11k_ext_irq_grp *irq_grp = &ab->ext_irq_grp[i];
 
-		ath11k_ahb_ext_grp_disable(irq_grp);
-
+		/* The IRQs are only enabled together with NAPI */
 		if (irq_grp->napi_enabled) {
+			ath11k_ahb_ext_grp_disable(irq_grp);
 			napi_synchronize(&irq_grp->napi);
 			napi_disable(&irq_grp->napi);
 			irq_grp->napi_enabled = false;
diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc6..2e7dfa8388b01 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -455,9 +455,9 @@ static void __ath11k_pcic_ext_irq_disable(struct ath11k_base *ab)
 	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++) {
 		struct ath11k_ext_irq_grp *irq_grp = &ab->ext_irq_grp[i];
 
-		ath11k_pcic_ext_grp_disable(irq_grp);
-
+		/* The IRQs are only enabled together with NAPI */
 		if (irq_grp->napi_enabled) {
+			ath11k_pcic_ext_grp_disable(irq_grp);
 			napi_synchronize(&irq_grp->napi);
 			napi_disable(&irq_grp->napi);
 			irq_grp->napi_enabled = false;
-- 
2.53.0


