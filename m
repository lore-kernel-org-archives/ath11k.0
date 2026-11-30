Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8C5606A320
	for <ath11k@archiver.kernel.org>; Mon, 30 Nov 2026 10:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FCuzbPNl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6wpaJsE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=; b=FCuzbPNlEmdGyf
	g8e0rYCH3ISk703305T/FZ719NGNQzf8JZYK8pfz3SCVRlVd+wS83n820zn7fVzmuGmehg736CqpZ
	lyZYsMcE0r6gNpM7lZlAEX5NKVB+VEkZuhgf1yWOaHJemqulD8pWE4jrKmqCgOwhJKSPH25R7yGor
	rzH05F2gGbR8PiMbAjt0Y9EKr6ZpoItYfXdxqa69GQlu7UQrCpwknAYce+aBfGxo5293zknIXh+5z
	pKRHFNf2i906evqcQ8pXme6SxQqdhF6SV6HBtkrDACLrW0UFQrPvGtL2t6yObf143iUv864jQmUx/
	CQDGm75V0Bt7uTGNjT5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyld-00000004AV8-2iSe;
	Mon, 30 Nov 2026 10:37:53 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyla-00000004AU0-45qT
	for ath11k@lists.infradead.org;
	Mon, 30 Nov 2026 10:37:52 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so98155425e9.1
        for <ath11k@lists.infradead.org>; Mon, 30 Nov 2026 02:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035069; x=1796639869; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
        b=E6wpaJsEuLOOSppeURX6jGArdhbgHazyt6NSa1o/c/lu5GCzixZlAZ1zxAIS+cUL/r
         gKTCMMzTX3MyVG4/3R7Vua3p14aqKWZmSUxElUmEJPmI31op09BmR68F+0Fll69BXmXo
         nah/o2gyOkFXxTLeCnS93ew6CFnpheDK0ttGwrUR7XlUQ9a+/QEjhXa9FWOa4PV28nmO
         Ku9wyimlSBo6RHVOK+0P2B5tko69sgK8vOTrizF/fixjjCUFQohB14tEx/So0r1k0szC
         oRHsTfJ7Ov6buRm5or330nKWCnuMLeTB1f6QsV6ZsfW5vHilOQhRdlFDE7EXqXZfXVRp
         UFhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035069; x=1796639869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P61z/moxXwXIcR/rN27CGLNc4NxJqrD/R5pkMMA6Zts=;
        b=Af+ScfeI1wLj9r21wt/NwAyQAhP/pVjxINP/UDdJxBFQLnolshnvzgJoyTpgfpotFd
         mbqXKMOoiLmvB5ooRI5TcbuDc6En4HkOBTuUP8giiSRfxXTljfuQLyxBpIuZ2a3pQTOE
         qWi9uEGsbch3u8+BEv93OP+4dGGdqKoLFnAXNKTH7WlixNgLyqPuiqQm3y8HWW98DpVe
         XZVZAHc6bbm/S7pq+0p4xh/ULx89REJK8mo/BLCmsn90IqbxINQJ/BL7B5GLXkXCXmg7
         tvl5jlw13mgA395ae0joSWm+677Y4OqLG9hmMhmFFtb4NMvN3Q0/g3LCtpEZc7csvHnM
         c07Q==
X-Gm-Message-State: APuU4Z9xINiKglzPhPqcL7bD06HoQTpXDOBerD/G8uf4DT4oJ2ZWJVYk
	rOObKt6Tgs8uXqWvLtdcUrPwhYBqLr5x4j9Uba2CJSSvAo1L3+z+ANGwXGFl4v7hJbw=
X-Gm-Gg: AZFdTZcJTp5EI+ifz9z80fYjKUktO+3lTfDZguehUbH8zUGgLR84wgyMPGrlHZgf8n+
	d0xl85B4+qy9GW8Ay62RYsSkEj2WpfMxiI1KcSGRqOB3ZZqt2b2OEoETTO4Uq1H02lB55YnwtX1
	0IO4v77pJZpgy6v5osv+WYUoImhiJzh6sZV4EmEHZ0ttfdBWmElRvjKGqTM6sRzcvqjU/HfBrgC
	OXkwDasPbXRQfGsj/ma4mGGNkxFJi2SnhIMmcSvSlAkh/gF8L/b/w4jxXb0DYWi+TcIesNlUiPR
	UxW7r9vQrY0rpmRhjhYZIp7rm8+lxRfVLQKfgHFcxDrXxNh2MX9mG7H5k3RctUJ2zHWkLNPmB8h
	H5LOmwtUMMXiYLU3XxUzTU1ie7xwJWfUvSENwFDQ/pPNqsTCzNrONC6cFQTxEFeEposJeIogmrK
	64FHHE/77F8ztpHCuiC/RDUT3IhUzUwnMyjXG2fkYWZG1f+gj6sleaRvfAx1BnIsRJsUN2z9We1
	t2da2T6Mb7D0QcotlaKnudnYxULrDCnx5OLtB0T4X/YWVf9WZl/TVE06VKhZJhV+ZvjOdR20PQY
	uBuZsx+d1gEu2XYR7SvJHhO8weRjZlpf4VVzhTjr
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bb88938a62mr669376405e9.28.1796035068825;
        Mon, 30 Nov 2026 02:37:48 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:53ea:58ac:7887:ba47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm60966840f8f.47.2026.11.30.02.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:48 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: ath11k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
	jjohnson@kernel.org,
	kvalo@kernel.org,
	lkp@intel.com
Subject: [RESEND PATCH ath-next 1/2] wifi: ath11k: account TX before TCL publication
Date: Mon, 30 Nov 2026 11:37:45 +0100
Message-ID: <20261130103746.1072617-1-ooonea@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129224327.744212-1-ooonea@gmail.com>
References: <20261129224327.744212-1-ooonea@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_023751_022592_74AE9636 
X-CRM114-Status: UNSURE (   6.26  )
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

