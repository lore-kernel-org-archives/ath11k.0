Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7905F606A68B
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OSMUoPRe;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JSWHVRQG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=; b=OSMUoPRecU4EPn
	liTjkRD49M0L8NMuzQsGAiN4j1/Gek5/5vw7BzYlATOU6XCh6LBN7OCRsKzAyfT0yhNUlqtPnO5mg
	YMmOEiG2gjtQUL+wz/rBSYfNQJFM+/dkRJYl6lqk1uTaZQtWcTURXuFhFBVSpUiQmb39Mi2fLocNN
	mbnofCUKZAPsH729l4CUm+dv+0CWymq7r23Ab4Vj0KSmw99ympkxzI6oO3WUAwS02hHmGWZRWKIW8
	TxdcfB4+RuBzHqErSqTx3o7gzujDd/VGYimLhfAXBybpFW6d5eB9VzisIomgNnc/4JczDn9izBe9R
	uXgqSfVsNvC8BqVouOsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMN-0000000DBEg-3Kdn;
	Wed, 23 Dec 2026 12:22:23 +0000
Received: from mail-ej1-f43.google.com ([209.85.218.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM9-0000000DAPh-1xzf
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:20 +0000
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c530a7692bcso218318966b.2
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028527; x=1798633327; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=JSWHVRQG43thTSVdVxWyrjGV/C8lgm/m9JsGQKRhLVWMcPqt+bx2//uch9W9WEx/d9
         eG+cSeGtMMla3Pn8MmCw6+yC404GV1GKGhPNXRS5LaoW8qWiwykjolbeFn0T7DRAdrQY
         C0N141jiTh6KciTOmae8f5Ho0j4Vx84jsoJPGzmWF3TVp+87nelhk2ogqpA8HMOmFHNZ
         5KRI+d/AcgpAZ1qmdaxayvMp5a0RbUgaDQRem5fgYPo3xr7PlhYsVBKNTByQ0HeEeMBi
         Rzg9GxfPTmR+f+m4AvJEM95fLc+F8tc1T+DpMq7bxxLJnwfDGjBjX/Kq+qubkBPPTd1n
         rXQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028527; x=1798633327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=iyk7Ni9WOY8zrXpGQ1EFCTe1CNOgsgcOWGuQ2fucYHABwfGsyifIfx8/ML5lGFKW3L
         M2vl+tYClI0cyZT6P7wdKz9QzztQKwiKAUs/Jl3IXBe1rd9DAaKIskpi2t/4Xp64ipJ8
         6Riwvd2x72vKOcj/1QgTG4gsSAvo690ZITYogNiXqdu8tciQIyFtA4tbXzanN0qJw3lY
         5m1emTgwDcZXD8hKswJuWI0oyzUi94BauQs1oVlibFOc1CeIUDvqHjDTR+XI44/rpeSH
         ECjGXznS/V4XwkwR1ojMNi+2sEnw8C/HxDPNRNxXMAF/ll5RWiTV9lkpvc/XTHxuCXjH
         5SUg==
X-Forwarded-Encrypted: i=1; AL+hErHqJowRLMc92doU83+A+qelVPhbipIZY6f/ArXV95Ls6dUEhe+fbLUBI0PL8syteWN2EG9LP1o=@lists.infradead.org
X-Gm-Message-State: AB4q+uGV2spL0xsjzzAZlRJkHzrUTyCJ7R5fHILfZpqNEosBqvpG7T8o
	Tl2O2/aDh2qeqV24wILi8bhlctJSG5lCBC6LyNto6p0+rFNj8crJTkNq/+Evamx0UQ==
X-Gm-Gg: AZFdTZdo39EVjU/FIrspsiKTKQxKBHr3Y7zal/n6iBargdYvuaSNz3PuSn2+xghTM1M
	jauA+jJi63qrVkK9jK2Sf8ztvCnqzVo24Xr3JwQBtirTkVRok5cWXawVoP0yMWZJS5Hqhllb6+S
	RHlLaGYYeMjbu1vaxy57zGpTmkefybnaG6toEyKyunexZBXPGTvajtfGQgSE0aQxKpaXvOZVhW3
	JOp2uVQRDfEPWJswtO8xVYcAbR2tIvJ5INAQRW7ePf2/NEhfp/zIkoWgaN1G4pk1FWNBEprFpEh
	c0S/CIX0IqFSXg6pHEzGqpjju6YjxMfu915l745IVKs4QcxL4VK7qS2OUa8FMWLxoGKyW+i2QHU
	YmXkmxB5i4wSD1olZth4ll1cVb8yNQIPekyYhZENbw2awYa861J7tI9iT9/jnxPBUX9RzMBBflT
	LjsTGUdfbwJ/Kx1tXROyNeWx+mMrvfQjRQuyOnrvrWN0+wH7hv5CNWfu0ieg88+ZmROu8vw4Lpt
	bj3+BsXbc02KNWzkG66pnCnoh9WLJmLNsCvgVm/GfOovhVdL+yNti9Rs2r2AXN96G+yfaqqlz0p
	e+KXQPsKgjH7uSi9Uz4eXH3Os0e6DCo2c1LXcA8AnGfFYOvj05kZrt29aFcqAKdwMBL04iVp5Ho
	tO0Y2RYdUGe6G23M7OAMNOXi9jmaVFZg0pIJqwVn2Ecno4vSI29iJJspSt/m3UBFMsMtrkQH//x
	UR4DNNL8HFGyRZCCp10X9IXdMyLb/X/GVXkD4cqGYaMyGgiGCVLKh95wg1IxEL7QeMZYNuZnWrO
	g4FptPgC3swEQgKVlF+15Ei/kjBqigI7PmfOS+KjeDRkIWephK104m5SvMA2e0DJ++ykSYlkDIy
	ueAnh0G3753Ea60/ec4fnswKFD+O7cbdVw==
X-Received: by 2002:a17:907:3ea0:b0:c50:e9b4:3c9f with SMTP id a640c23a62f3a-c59ea80138bmr357611166b.14.1798028527080;
        Wed, 23 Dec 2026 04:22:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 10/12] wifi: ath11k: trace the whole PPDU statistics message
Date: Wed, 23 Dec 2026 13:21:50 +0100
Message-ID: <310ca37cfd89bd5757f8c8637ed59b5267eac0bd.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042209_601558_793B1E77 
X-CRM114-Status: GOOD (  10.24  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ath11k_htt_ppdu_stats event gets the message from its start, but the
length of what follows the 16-byte header. The end of the last TLV is
missing in every trace.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index d3d812408b9cf..e842229cd3e35 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1586,7 +1586,7 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 	}
 
 	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
-		trace_ath11k_htt_ppdu_stats(ar, skb->data, len);
+		trace_ath11k_htt_ppdu_stats(ar, skb->data, skb->len);
 
 	spin_lock_bh(&ar->data_lock);
 	ppdu_info = ath11k_dp_htt_get_ppdu_desc(ar, ppdu_id);
-- 
2.53.0


