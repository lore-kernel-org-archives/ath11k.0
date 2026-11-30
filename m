Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E954606A325
	for <ath11k@archiver.kernel.org>; Mon, 30 Nov 2026 10:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ahiChiL3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V6iq2VOL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N4vlZsXojWOt3f7yVvYwm/MdV6T8/VuwySW2pkqMon8=; b=ahiChiL3wNRTVl
	KE1woDSvwtyU4FkNC0fK8oZnGCEsztvGKkpHcsMSq5OMpa0I7T25NcQ8sXIEWf0TXrr4yVEg/VnVb
	Uw+bxIszGPQA3sJBzrY8kmxoqdLWIkFUuwosTPRMSSpiNLHQP9Zr6s1l8kef8yyROSijoKJscxr9y
	AmmOalI6oYnDzuYDl6zdLux21loFqoRcibsE1k8shc7Uo86wCBokrhQJpBy+br19HfwmufrxshwGV
	uqv9k8B/7M5gW8ng3Yrd8I3JyLVqylSlzXQDIb6gTctU50DEPyoYw64ARCjuI2RNdIybu343CvK7Q
	WWIpPDpx816WtR2/l5Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyle-00000004AVZ-31QG;
	Mon, 30 Nov 2026 10:37:54 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXylb-00000004AU5-3LKn
	for ath11k@lists.infradead.org;
	Mon, 30 Nov 2026 10:37:53 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso9174630f8f.0
        for <ath11k@lists.infradead.org>; Mon, 30 Nov 2026 02:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035070; x=1796639870; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4vlZsXojWOt3f7yVvYwm/MdV6T8/VuwySW2pkqMon8=;
        b=V6iq2VOLa1PHyGaE1cDSYmzF97Kpza//NHC+CsR2b4SkjbXV/wH4H0kraRWBHMAGia
         GKA+ILyuMEGOBEqDvrt28WpkrbnskEI2uMDsaByTq81PDU6yxKZJSkWPlt3xRiXu4fGL
         XePjxOcVePhkmRYsT3EERdlBaKLs8UPyJicyeF/+QIq+iJ9dvltl6yU95inHfeVo68F5
         h2Mz7JfYqAyZ8/rcsKQCNYR+HgAJC+OTkorRxf5/JVRs7yihrAEYh4gOg/TWeId6zdmv
         2+P0oFlWV3o/ywR+yXddQS7VyvPz5k4up7aIJrHCu6mrdeoO0LcI1UHuBpGpyAyOFAYb
         H0Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035070; x=1796639870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4vlZsXojWOt3f7yVvYwm/MdV6T8/VuwySW2pkqMon8=;
        b=HoHQ77sAxVbcdqNBzybJevUqzN6cyc9km3hbLpd5rrAzldMusfu01uW4bcsiZftXrE
         JamaD5I366KqMjix5ZEalh/TvgbW1rne+mWRRsY/sqs6b7MV7xuecjaxErKOngMnMr3m
         5DZtN/DcJl3gJw2gzO9AMYtqUM8vrILPAIUsjofcbG7zfbA6XcfFOKLIZC1sIBCGdvgf
         HgnA/ILagqZShAGPqv75wAvcEiRwbHPTT17EnCHpMXfMuBgAmfWSUiNvJCNFTDzwtlEw
         HnkfG9g+WM/HuspwuIZVbMua0o00W3gLT4j5VrjkkVDNUqpJBHX/jIrbm/e43CsOfzmt
         6nLA==
X-Gm-Message-State: APuU4Z/xsGWAvQzgDN4nlQR+iBLiyYKUkQu2BPpuRKnQWmmmTSYJA6JF
	JnbmTkgNpM+w+fXCKeSDXQgAXSrJNRbUfCo/xdL4oiQqAutUdqkEoaE6Lb2oZByReGs=
X-Gm-Gg: AZFdTZd3v/+AQyCVn3/eXiYqrBgXjlki0w+9fNTqv5FCZkmRugzbk0ocF5+n1Ng0xKK
	e0sugUF2+7Cs8Y5weUuIHjoI60uLbmi1BO6Jtxrl7sPXoZ8ByYmF42BQUgoBhTK29SVfJ9wU9et
	DIOu7QsHKhxnaQg9twSHLPkLL0pifp1RiGphnh+pfeIWjqyT5vsKhQ+5smC5B+CXEkjAst8jW6k
	Q9NUoG/VoXXddygLxyx6L5YEyGJjD36mKODblJeidALCWya2vRF2hXSyNW915TsgOifK5r3c2Fj
	VqMdku9ecOLpwMDDplXF6b3ViS5SUZetJhHJPjc9/YlziUD5qSXjTQrdGFc3nnK+UYfbUbCW9Z1
	EYYjJIqMvh5Fk5p/oVgBow9Sniy7c93/vnVe+8Jjavjny884+zbZ5tlQ763ybDbXuB37S0bLspE
	Ud/5nRQHcqOarPWHIX7DAtUxXlFGZd7JlInmfGLKu4OtytAeNC30JW/7apLEewlb8MeA4LBWoSn
	1IcmDQAGKBO6+yVlPr+A7/0P/9RbEqRsuE4vDYh3aYhzHEfEt8vCOMbxjmsK1ZR1Z99j3rNyHN6
	5HgDc9RCmyHIWbZiJ8RNY/6qlcDSCmljm9/VgJfZ
X-Received: by 2002:adf:e00a:0:20b0:490:1881:80ec with SMTP id ffacd0b85a97d-4abb3a4d2camr47091769f8f.36.1796035069783;
        Mon, 30 Nov 2026 02:37:49 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:53ea:58ac:7887:ba47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm60966840f8f.47.2026.11.30.02.37.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:49 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: ath11k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
	jjohnson@kernel.org,
	kvalo@kernel.org
Subject: [RESEND PATCH ath-next 2/2] wifi: ath11k: dump TX data before DMA mapping
Date: Mon, 30 Nov 2026 11:37:46 +0100
Message-ID: <20261130103746.1072617-2-ooonea@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129224327.744212-2-ooonea@gmail.com>
References: <20261129224327.744212-1-ooonea@gmail.com> <20261129224327.744212-2-ooonea@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_023752_329437_1997FFA4 
X-CRM114-Status: UNSURE (   7.31  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The device can complete the descriptor once the ring head is
published. Completion can release the skb before the late debug dump
reads skb->data and skb->len. Dump the frame before mapping it for DMA,
while the host still owns the buffer.

OpenAI Codex helped trace skb ownership and verify the AArch64 build.

Fixes: aa2092a9bab3 ("ath11k: add raw mode and software crypto support")
Signed-off-by: Giuseppe Piscitelli <ooonea@gmail.com>
---

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -209,6 +209,9 @@
 		goto fail_remove_idr;
 	}
 
+	ath11k_dbg_dump(ab, ATH11K_DBG_DP_TX, NULL, "dp tx msdu: ",
+			skb->data, skb->len);
+
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(ab->dev, ti.paddr))) {
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
@@ -262,9 +265,6 @@
 	ath11k_dp_shadow_start_timer(ab, tcl_ring, &dp->tx_ring_timer[ti.ring_id]);
 
 	spin_unlock_bh(&tcl_ring->lock);
-
-	ath11k_dbg_dump(ab, ATH11K_DBG_DP_TX, NULL, "dp tx msdu: ",
-			skb->data, skb->len);
 
 	return 0;

