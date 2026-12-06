Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01651606A321
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HfYKlX8N;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iVssWcMq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eKfz8ESYrfkKUz0NcyQlYAPH0bqPgdUD6pgmU35Uakc=; b=HfYKlX8Nl6u3Mx
	V6UOLNkkgFB/fCBt+fkyYb7G7TWV4bnO4QdVnO46445dwqJKRParF1KG6atlWzx5XS6kXxyVGTetI
	wxp4zRzClRD5kbSA3zs7Mq5z51l+vf35mNNvFAXFUg5lYBfW/1rbUkJxa8oUWsxmkHKeg9T+CuZUE
	/MnaxDjI+crNB4OGLKiMeX0vMjb+fhX3Sma/2PQjhtVI+cHhSkKHgMBjDLti4WF284JUuOnlS/xPL
	ein2+XU+hAOrQpzZ3UsX8We1SAhI+dTqeAbQa4EJJkfH3I94D98aQckfNdvVTEQ/BfVExcYrrPHQL
	CmsOJHkAnYY7fQhcBBCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHm-00000004BwN-2gIJ;
	Sun, 06 Dec 2026 23:04:50 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHh-00000004BnC-0kxN
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:49 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c554de631e7so100587566b.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598282; x=1797203082; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKfz8ESYrfkKUz0NcyQlYAPH0bqPgdUD6pgmU35Uakc=;
        b=iVssWcMqX5tY3tQBsevdHP8IkcFkVRsxjWA/mmTc/rDD2tNHq9MCcuDlcZFdnFahgI
         DnHYFvnpodvqut/vr8Uu87ug+DP5Y1E8lWfLHGkgDhbxcrwrbTOyVip2izOZMF6K0Wjp
         BjoRcgB8qnbUxIbkYnIRRlZVgzpXfJ/20Z2+rQMseZuOHHpQq55F402BS9gC7O3NuUn8
         yy8uL9djJgJrB9FoKKzNGEKbu0Fg5PKh26wEDCBFMrGZIlwqxgbp1/ClhPXVckIa1a6K
         31ILWogz1dFWn3TIHWDJf2esVqKiBfxCuXGit/ZAM+I1FMnqYcVllV/N35x1NE6plLuC
         i4AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598282; x=1797203082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKfz8ESYrfkKUz0NcyQlYAPH0bqPgdUD6pgmU35Uakc=;
        b=grpawNaErl+fqyNad81BYIKACTpE0TvOgrntnBPtK5XHnlHCpH+D81Tn5iQhT3O8wn
         qqhbTgSYPcjgXjhZCkqFNxFVJfTSYpjiqVAqraij/UvMFEcrgRwFFDgYO9u1RfG7QRSG
         dMr1oxk0GnZ87feDTwYXTKDUzd5iDVTKBiZk+Mo1e3bNtpRLGt2xvu28RDwamMNnPe8P
         nM0pl+7v/D+QGGLnln3fCnkeBy+cqHBuMlPY1vMnOlNaR+ndzmqZc9ZXIjrmokNpZHBV
         cEdtqOIxhypZyKJhA21DPzKCiitwYHk0HesKXVF7+/oNAPH2PbaRkddeIGfRPPQQOV4A
         V7HQ==
X-Gm-Message-State: APuU4Z/eyOyST2HqLiIKMb7ICO0fPsx2DxHGFcWF2Zk/HMFVEQn8Led/
	FjzehqDh5J7jvkV321v+zhTeanC4rshWpNsS12ogxhqPrvTUfpRTSf01fX0KfNXwbA==
X-Gm-Gg: AZFdTZekJRJyfm0wWGOymDGcUMnRspOOXqZTPtQ4osjhlz1obuPCjfc83/LHxlHK6wl
	Pi+7kxYsWM2Tius9qQbeq/Fti7W3IISd8VVUU2/OHTl+iXl/4Beb24DyUuDn50wbPew/CXZWaDA
	W2tM/qdojg9FjyGwDPf1WC2gWs9ivziKLmp5mGrh5FdFuPaDRg4mffnJyLOc+DAJJ/WRYrok2IF
	kjQ+3MihdH7/3xVuvdPO3VW0/iW98BIoSqd58KSyRxr2gxbAuDBNLQ1GyFPmy2u7LSryKV92m3I
	bBTkDf7kYKRgNwV43G9R25ZHUK8/FJD5FAwflAzZo51u1FInrbLUP0bsiNE7S7TMAfz2/LYZrCQ
	v23W60IB0raimCFT5vMFDm6H5te/+FXDy+vo0Y0LN7tx3SrxsISyP2sJvHeQ5yIfDDwiHvx0dgC
	4p/w2/UP2tOmZhgabzQTIdMFf7gjiay7+eKOPxQtO5TR12ePyD7oHHAc6UD40fiCrNNKhdyg9hD
	FntzCCEGVYP0f94l8U/0HNxgMRkgTjXtiIcdYcFYI6Hv8aSygdoZG1MWrNRI4kOg4Rr8FcPhnWD
	TnPyoh7iBzYhOHSdhys4gKJbZwe4bnkxTPDBO6llsUzJlmAFn3lxZPFrtkgol1qHSoYErSSnUzO
	5881i+Is8KBfqfNIso+ZGqlSvwZ9tGMyUCyuepCazzUIVoXGlOY4h+JteM6OJe5TaDYeqU+aRSp
	FtY3GaxvryxaGVWXP+JcvBiREfuGzHBRVR16hBNSJkSfrcYE2ffNCD7gQE36wB+CWpJcp4t5cnR
	MzVJS5E7YnRQ1z2Wj2Iwy5Awim9KQF7cr48U9I/cBFaKYxdC0jdlaejp5ZnfjBdj0CCOOloUl/U
	v7wRqg0YNwc7mPfrHbSJ9QqgthmMtee0vtuxatMF324=
X-Received: by 2002:a17:907:d24:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c527560beddmr463445166b.44.1796598281941;
        Sun, 06 Dec 2026 15:04:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:40 -0800 (PST)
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
Subject: [PATCH ath-next 02/13] wifi: ath11k: disable the wake CE interrupt for a firmware recovery
Date: Mon,  7 Dec 2026 00:04:25 +0100
Message-ID: <20261206230436.620621-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150445_250349_CFC0A71D 
X-CRM114-Status: GOOD (  11.35  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_pci_disable_ce_irqs_except_wake_irq() leaves the interrupt of
CE ATH11K_PCI_CE_WAKE_IRQ enabled so that the firmware can wake a WoW
suspended host. WCN6750 uses it as its ce_irq_disable hif op, so
ath11k_core_reconfigure_on_crash() also leaves that interrupt enabled
when it tears down the CE pipes for a firmware recovery. The recovery
then starts the hif again, and ath11k_pcic_start() enables the
interrupt of every CE, which for the wake CE is an enable_irq() at
depth 0: "Unbalanced enable for IRQ" with a WARN on each recovery.
Meanwhile the wake CE interrupt stays enabled and its tasklet is not
killed while ath11k_ce_cleanup_pipes() and ath11k_hal_srng_clear() tear
down the rings its handler services.

Disable the wake CE as well when ATH11K_FLAG_CRASH_FLUSH is set, which
ath11k_qmi_driver_event_work() sets on the firmware's SERVER_EXIT before
the restart work runs, so that the disable and the enable in
ath11k_pcic_start() pair up again. The WoW suspend and resume paths run
without that flag and keep the wake CE armed.

Fixes: 69ccee619a38 ("wifi: ath11k: Add WoW support for WCN6750")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/pcic.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index b13858432c774..02070f0ed4121 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -876,8 +876,15 @@ void ath11k_pci_disable_ce_irqs_except_wake_irq(struct ath11k_base *ab)
 		ce_pipe = &ab->ce.ce_pipe[i];
 		irq_idx = ATH11K_PCI_IRQ_CE0_OFFSET + i;
 
-		if (ath11k_ce_get_attr_flags(ab, i) & CE_ATTR_DIS_INTR ||
-		    i == ATH11K_PCI_CE_WAKE_IRQ)
+		if (ath11k_ce_get_attr_flags(ab, i) & CE_ATTR_DIS_INTR)
+			continue;
+
+		/* The wake CE stays armed for a WoW suspend, but not when the
+		 * rings go away for a firmware recovery, which enables every CE
+		 * again in ath11k_pcic_start().
+		 */
+		if (i == ATH11K_PCI_CE_WAKE_IRQ &&
+		    !test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
 			continue;
 
 		disable_irq_nosync(ab->irq_num[irq_idx]);
-- 
2.53.0


