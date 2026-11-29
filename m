Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25C3606A31C
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 22:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gjxEwqGu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLn/S5pX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=; b=gjxEwqGu0Y5m331D0xJptiPFiu
	6sdV8lpDDWsZRPYt1YAOsWZfnekm+sMpxBoOwr/yPaxyqeTkjx7ii/T9sK8kQCGtEepKIvaIaTaF5
	aaCF9zc48HiPp7MHWzW1sCyM+ST9kErNvqp+fIXem1JEuRLOIz3/GXmurerdKV0VyfFsxNAE2wmlA
	smmObTIEEldHkWQin39T5XE1kedgA8wK+R5saEITpQfaXrnF5g07JZ2NULm/nco0fsvbLeXDaWT65
	wZYg4iSYQcO3BipnNo9gBqhF/1d3POPdZ338P/gGy6KSnLBjNbU/VmCm+eTU29r1GRV1LigwSwmMZ
	ft7pNTbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXncU-00000002Yak-2LbV;
	Sun, 29 Nov 2026 22:43:42 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXncP-00000002YaB-1oL6
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 22:43:39 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so92986815e9.2
        for <ath11k@lists.infradead.org>; Sun, 29 Nov 2026 14:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992213; x=1796597013; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
        b=dLn/S5pXCWQP3XMWUJNeHXpAizXiELmln3LSlGCTjhjl4Dfk08S8GiAusrIP3Caukb
         BF3TN70mxqXA4Ja8h8Wj6QROIfMdctGPejVbQvmDn0aHkQpiyXxIer+4E+dJ9vF00Z4o
         fbDygHbQiWBBnvHjSzlEu/DkwG3q9FqtkivCHCLBNt8jEjW4mOQb900Aa1b6MeluPSUJ
         JXLVtYrqVu1A3UcgZsl6nphAzACo1JRoEMLaRDt2NEqlW1Mwu+Y7nePUPu+BCn008mwu
         lc8XVXMOpJYl3oPFPHziNnktQCOqgq2rEWb3o9jCS6w+i83Ohflypw46UMySiXVHVrxq
         aVkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992213; x=1796597013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
        b=GnvrWHinJoepk5tEfcMSXP+fbZdoX54pSGIWo9eeRtf8wPE+e/IyOFQBi3jJ8Ff2iR
         QcXw+We+Rc+87zeczWflzLKBQsXkSM+LSmXpbragwEO9TtgdxUBL4e2IX50+hUpNuQUJ
         vsCzxDAUhkAijA8mt4oK0ca+wXDxXlRORPxMcx37KB9cjUtE0plz3oNz7N1OgQcD9VqT
         u2R6r96oRQJdlGoACWukwpGex6VeL0wLii8nbm67Kvl4li2olNRYUouxdLeq0K2lcR29
         DzcdM2mrKzM4NRyYW8/SdPOpRvNBxlsmp26+ZyvxDkyKrLTqxNeW5QITf57XnW89c16R
         DkLA==
X-Gm-Message-State: APuU4Z9uitHqJGlQnqJ0owtvgEWGBwjIvt8aVMuseDVjUMi217BXcksh
	6TE7tsPNqbXQalO6V5uCSnIaNEnDTilHGNxI2STNJsr3xPo5gTWAOweVyT7d5pnZ
X-Gm-Gg: AZFdTZe6U9xP23iLVCyKKJ5wuHyKmXM3vRHC00T+/FafddXzG/jN1tWxjNyZ3gx4vDZ
	sHJZ8Ovhpjc7E+IP2Aoirmfu+xeCeZrV3R9oDpXTfwZ4q1TPy7Wkns6WbPH+2h0/Hgq5lWVN86B
	tDwcB54zFayAlo4+eOjTYLoQiJYjOBYnurH46bSnIGxk4X/PXMcjG35lleCmmwLPdt4wMQAB0LZ
	Bb3h4z0iVIBAEBCl5b7Fv5DXal+kY2mVTnP2uBaCDfG9cKHfnYW5SatGERfxG0nhvlcBQGWIbVh
	gbxmC1uinqSljePJeUWKvS44NkjbjjvobZLztvGoa0LQOuGjGDD9pihuMvI0ZxpXcWx9NtZHbbj
	YuVIhqYWWx+kK4KLVfvbVp6TOcrqMb9XVNeUha0qTkJ481D25LIIZ7DnIZjnDlRo2ypV+BeFM+M
	Kb5XzMZiwZq3q+X0FpMmtRfJk6AkV2Z6n4gli7rhcCf+unH+rc+BGrMCSp8bLWDrZ3U5Eio74Z9
	VGpHS9//+v8SPpVhqhul4UXXutnQ+Lo/yFtc+7iU9eoobiE6ozvYswasn0rbtKafzNqOtzohrNz
	T9HEmU1uM0iRihH6patfnK4s6xVWskwImmo25Y0Xrw==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr626029785e9.17.1795992213400;
        Sun, 29 Nov 2026 14:43:33 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:8861:5ef2:57ea:3308])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm904782745e9.8.2026.11.29.14.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:43:32 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: ath11k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
	jjohnson@kernel.org
Subject: [PATCH ath-next 1/2] wifi: ath11k: account TX before TCL publication
Date: Sun, 29 Nov 2026 23:43:26 +0100
Message-ID: <20261129224327.744212-1-ooonea@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_144337_479300_F14540A6 
X-CRM114-Status: UNSURE (   5.36  )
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

The host makes the TCL descriptor visible when it publishes the ring
head. Completion processing can run before the subsequent pending
count increment. Increment the count before publishing the ring head
so a completion always has a pending frame to account for.

OpenAI Codex helped review the ordering and verify the AArch64 build.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Giuseppe Piscitelli <ooonea@gmail.com>
---

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -256,6 +256,7 @@
 	ath11k_hal_tx_cmd_desc_setup(ab, hal_tcl_desc +
 					 sizeof(struct hal_tlv_hdr), &ti);
 
+	atomic_inc(&ar->dp.num_tx_pending);
 	ath11k_hal_srng_access_end(ab, tcl_ring);
 
 	ath11k_dp_shadow_start_timer(ab, tcl_ring, &dp->tx_ring_timer[ti.ring_id]);
@@ -264,8 +265,6 @@
 
 	ath11k_dbg_dump(ab, ATH11K_DBG_DP_TX, NULL, "dp tx msdu: ",
 			skb->data, skb->len);
-
-	atomic_inc(&ar->dp.num_tx_pending);
 
 	return 0;
 

