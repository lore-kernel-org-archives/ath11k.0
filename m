Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1556B606A325
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 22:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0ifvNkZo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mORiPuqj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N4vlZsXojWOt3f7yVvYwm/MdV6T8/VuwySW2pkqMon8=; b=0ifvNkZoYJbnmc
	qKq+Hrxq6jWBzdCvN1awfHfmc7RQDspyix95Oftd/c64pmxGsXDD7Bnz6XphYgba4ycfPR0SGwo3C
	DynOr/y0wOoqXsCNtLbMCr6MNkJfmI1qnlxdUWOyi9MVwg/CN5XnAaQdpLCmjhbx1hfaUbu0irY9h
	Yxu+HU4eGXOYRH4JeMpuKaEigyrtbqAPge1sDScgu3VYjqaKYPljQ0ia1lny9C3PZaX9ERDKaQfhS
	d9HqKwXTdMA9zILrcBSfLSGpT91ndH+WWLFOPXYvh9TTVy1uM4Ox23yehKcRp43WT6zmEEt89ZGRy
	bm6tUGbYJB6/I0Ez9OSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXncW-00000002YbK-2gR4;
	Sun, 29 Nov 2026 22:43:45 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXncS-00000002YaS-0Y78
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 22:43:43 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so79441865e9.3
        for <ath11k@lists.infradead.org>; Sun, 29 Nov 2026 14:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992218; x=1796597018; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4vlZsXojWOt3f7yVvYwm/MdV6T8/VuwySW2pkqMon8=;
        b=mORiPuqjOcEQPFfHtt3M0eikPK8MPxyvbodF3FjuXPvkeD68hcJnRb8KgMOmRR88OH
         6FKZmTef64QKpyGJ3xJcrM3n9gRUH08sxJ7Hgp3Zfbbqh3f9rZs9PWhIzM0Zt7CggVJK
         9JzPw8Aw4pWEE6RHy3GGnors9P414bRvq+E+sygJO065s1I/jM1DURu03CEE5HKInEg9
         1mDe8OM7GG3qDX4nPdnC0YSnLaTtBUgSXFSibBMvIHg5KJVaI0kwrASZBWTMJJ2XfQUX
         iFqEROEiD+NOCEuqN1QEaeCNBZBcZWWUMNdlhuz08vtH3qQ2gW9skdg+vI8tz5ENr1ga
         9Mzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992218; x=1796597018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4vlZsXojWOt3f7yVvYwm/MdV6T8/VuwySW2pkqMon8=;
        b=sEROWHHSDdxuut+9JrW9gl+MsDJJujM2HKqX69Hug273H4qeU+j0p/KaGble1pB1yy
         XFgLVlQeMivL+MNcW0r3RfruIxFn6LKS+zoxgh1cZlc8TrLcZmE9RzstYfYCiySU3mEc
         hRhzSoUTDcJXfYkDh0Dx5FC+kteR75gsX7mCMQAeuCmvi11uii+xkMlNM2PlOKbitIkd
         IUjnxlhsjwEkBgWjMrYi1om6QJvO6KbdmKdsOBjyIyk7eeIfQrq+naVRlZVknwpQ87y+
         thwd5zRxn23YHDPQG3GQXvqujCX4iYx6NJFiN4toDMiF5XMMQhVCC/nNSicjerJYfbqY
         LGXw==
X-Gm-Message-State: APuU4Z9B5Ls+bkFzEcKqC1jkX3swaJiilTTpQfOvS+A9VeEPPeptqzqZ
	L0/OyjobsUgbh7b0Cr3+vI2Ox+A6g5P9ikRxX/8zywkGDaGk3Ve0s52ujDrse8W/
X-Gm-Gg: AZFdTZeWHE5WywGMUR+WO00OCvLKqV35HuJqu4g8oSLnZ4SO2szrUjR8Q697QWvbDD2
	p/EBEti9x/LQzvWzBPw29wscz0HjKxHnDF3x3x/D199X6dTmg429d7YAN2ZUhW1N4rJHmEHFZxl
	z2QgjvU5vmC0c/p+8nhZF3yVBbkI0djI3gn0sCWy4O12VpHN3juuFfiAixwMRmT9PCw1LSgi5Ns
	Qqq4wWsdqTCTrVF4/B0vdbPDXwMdSfIZLW0eTchyHW2U9EixdDkJSjdMYF5wtM1zvLrVWW2DrVH
	vOUqGwF2WSkUtja4OO+/okBBZpW/qPeWnZvS4d2A1bg38HbxCOpRgSUglme4OzZPuDiyXm0Gedl
	lKYzB+r0vx9ty4vulmFlX/XhALok6dDqreQpeKjFVJy8moqwmpUi5lavttoiW+XAVxpCh/C5I+m
	ihqfwDqfA34g++n0xle2dGOYntt21gE61RyOjfOsxC2hRufXeCEEX9bm1KTGMRYEZ+wtrH75Tk9
	X3qG2jx9WAlcC1dQi2snOfbTbU6DiRVum4KAwFO8gqfxBdfgmZ+42drSAlqnT/SNquoj8yUkqUG
	msUQNdqWjLPPEkvf9NP+3BHMjwEwgN0Q6UX+5x+XAt3kIDLUuRMjoZFH6uNjqg==
X-Received: by 2002:a05:600d:6512:20b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bbbe79013bmr67683575e9.29.1795992218208;
        Sun, 29 Nov 2026 14:43:38 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:8861:5ef2:57ea:3308])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm904782745e9.8.2026.11.29.14.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:43:37 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: ath11k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
	jjohnson@kernel.org
Subject: [PATCH ath-next 2/2] wifi: ath11k: dump TX data before DMA mapping
Date: Sun, 29 Nov 2026 23:43:27 +0100
Message-ID: <20261129224327.744212-2-ooonea@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129224327.744212-1-ooonea@gmail.com>
References: <20261129224327.744212-1-ooonea@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_144341_511537_0D90F5DC 
X-CRM114-Status: UNSURE (   6.77  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
 

