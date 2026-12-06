Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629CE606A6B1
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X2CVh+rR;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mG4WUhrm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+y6xSKGcGGNDIEokeWkn9xTGCNdwJ9DD9/zjD7a8Zgo=; b=X2CVh+rRscZOvv
	ATSaPaCO7vS5c6F5vRx3D2TrLSPObQhvJEvnWfrIQvmozacVW9kuACKemZZ6QLtdsMSKkED/XyiVA
	vUnBCZnfbJHQgU9z7X55TAc8R3BCBNs243lm9jSC95/kt43eWjb/8pBBU/w9fBVZ5mMrJeVRKPVGZ
	Z0eyD3Hzbv7Hmkw8zMn1c5Ejq4GdSfTRXUtSD04i5fsNnlS46N2QzbxAMLHHXdfFI/UWTbQUwhK4i
	QQBBhPvy/vLplA3hQ4ZADG07gFGuvMUxaojQ6FVkNpZekSzrb4e65mOovEAfqQDztuX+ouvro7nIl
	F+0U9SAm0qg91VF85ONQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLi-00000003leu-3EqW;
	Sun, 06 Dec 2026 16:44:30 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLd-00000003lR2-1j6e
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:27 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3110263a12.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575464; x=1797180264; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+y6xSKGcGGNDIEokeWkn9xTGCNdwJ9DD9/zjD7a8Zgo=;
        b=mG4WUhrmcELSmWudS2QkyxWmaa5MSDpX+TSNU/VKfRAxtpRaURTGzzNdJTlYfzIvZK
         cDpY7XbgyNwu476fERjjl8rT9Bs1WIAEmYaZkiyuhJlln4W9hxfDtkPhZBPaC2l9yyKS
         jHJDOslheRbKyoL/MGmn6UYSdMJGxmvaXZSLbT9Us4JH+eLB0dkocQ0YLzoMPnd0lOG2
         PYI6RYjxbwBwO9qe0RJlCIY8j4coTJ1qzsmZyBTRw3AVywD1y+S0KKsFij145LPshjvb
         ymPBZF6uyU9hXVbxd/vPHdVTat5mibG12OJ6Iw/1d7jUhg0XeshtCtEs14dr8XrPoPuR
         U3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575464; x=1797180264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+y6xSKGcGGNDIEokeWkn9xTGCNdwJ9DD9/zjD7a8Zgo=;
        b=FYopvhedfmGOvYZZmy90Iibm3XVE4U2tIh3tUtjKAFNOQLwalZpvdTgsVyQlgCGEld
         KpOp2+xt/MlBSGv5UFwioWDMKdVNwqIxCcyuwUMjaMb04M61awB0O7oJk8aKWhqHho03
         4yTY1zCMaUnQ6prZyLMp/wVrck2zAnPOltgainx1TM+KxpMpefUy09YJCGAR6Qw6QRvb
         XIiATy7DrM/8cCi2cAcQbbpTCsAQip0MECj19rRBoaQjofBVR7GrLxjgOxuGPEUuKCJp
         rWavuE0cs2FaOYqGXH/yQp6/uTwpmPJDCMWpp9UdUr+IGHF5t41ilnkJrjk5dr9lraJR
         MRcg==
X-Forwarded-Encrypted: i=1; AL+hErHT9jponfiSi/iIQx8tlhtC3GhTrdRusSLAJFtEkaeTitWwp94yvDo+dWHs/b3nrEe5VRca7pU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHGkU116mP9VSKYrfb0z8ZLCwGXt6UW+FVDSjN7qVBuh2hGne78
	o7DFccsrB+eAFhSQol8y17+BMH/K4NtGyVm5mpNrOlul1P5kOybjPAPmHzV5FgdEaw==
X-Gm-Gg: AZFdTZd9fnilzfVnqSI1EZGrsQ7pZiyTVZGkr37fHwT3gPby3QcpsbIKWvyc99eMYNu
	OrOLQF2OXYbv6CNZE7KKSST9fPBbm2JrQGV5BJkBkyCTymnc6XzIQCrOMWMIizz7EPczCVbYnFc
	D1hYdUxk3FWBT+gEy4H54kpYX59pajujp699Wli3lDSZKJm7u9qBBgklAUdcNEPSp7rOS4mXl64
	DVzwgAb3tRfnyZ6itPLTqeELhagwouoqI1NzblPAbR8N2SUOSHxjhV+Wg5jGga6y63WpVBrcJzj
	dGTUWFxtSBUMKzEmGzaz74q4wExtiKfzOHOWREUicRsVdhkX+CMmPh53mhFxHSsndsZyUJgzeow
	sUNSJyY97zK5z7nJDxn5oKIL7QJNDHDJZM7pGDDQjgBg8DL8xsXGBtBU6F/ofZNY03ITOycDapU
	Lw8thOSPCJ6vflPXbiZcmatHAw3Hmk8rEzzcjzFRYLfqQ2XPxXXIg9JuiMxXsZMc0qiKalGuXEL
	tHchVGs1m+ppCQ9AkzPWKbcAX4R/ZZQeZ6iajUFdY2py1n8Vzb2hd6KAccaLlETgcVN1vSGhtzy
	qiKYoHnT4G1YLQPa3Rb/r0jUUdWhX0Jg2rI7g4uE7jR1zktcnm6zVxFs0mnFxM1wGT1Yvd1fTlJ
	pkperf+dy2oJhjCxQ170JFnh+eNtcpC18GwLpoh0oFg3mo5w5615Bep3xQkhp7EGl34zphUNngd
	2TzwALeShMtlNB0Tah99n5BL9IAypmUPGtE5bgW1S7A4eti2ztXW9j0JbMpdSZ++5m7nFFIfjtm
	d1267gZVEps8Z7D8QVnNm//iN9SiGIPYS5cS9mCTEuZ56fVj4Mcezu9dHszeg5kr7TplpLWmp9Z
	EfUsC2x4FNladmBJ94tcGbFOeuc/xOD4pe/hoX4n56E=
X-Received: by 2002:a05:6402:3554:b0:6bc:ab23:98e4 with SMTP id 4fb4d7f45d1cf-6bcc04e38c6mr4895006a12.6.1796575463687;
        Sun, 06 Dec 2026 08:44:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:23 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 07/14] wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
Date: Sun,  6 Dec 2026 17:44:05 +0100
Message-ID: <20261206164412.2654357-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084425_683101_7612741A 
X-CRM114-Status: GOOD (  11.40  )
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

ath11k_dp_process_rx() counts every buffer it takes from the REO
destination ring in num_buffs_reaped[], but returns early when it
completed no MSDU:

	if (unlikely(!total_msdu_reaped))
		goto exit;

That skips both the processing of msdu_list[] and
ath11k_dp_rxbufs_replenish(). Two kinds of reap end there: one in which
every entry had a push reason other than routing, whose buffers are
freed, and one in which the device had written only the leading
buffers of an MSDU, which stay on the on-stack list and leak. The
buffers taken are not replaced until more than three quarters of the
refill ring is free and the host2rxdma interrupt tops it up.

Since commit a1775e732eb9 ("ath11k: avoid additional access to
ath11k_hal_srng_dst_num_free") total_msdu_reaped counts only a buffer
with a routing push reason that ends an MSDU; before, it counted every
buffer taken, so the early return saw only empty reaps.

Process and refill whatever was taken.
ath11k_dp_rx_process_received_packets() returns at once for an empty
list and frees an MSDU whose last buffer is missing.

Fixes: a1775e732eb9 ("ath11k: avoid additional access to ath11k_hal_srng_dst_num_free")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9f6872f2c8e1b..bd4b72da47869 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2870,9 +2870,6 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 	spin_unlock_bh(&srng->lock);
 
-	if (unlikely(!total_msdu_reaped))
-		goto exit;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		if (!num_buffs_reaped[i])
 			continue;
@@ -2885,7 +2882,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		ath11k_dp_rxbufs_replenish(ab, i, rx_ring, num_buffs_reaped[i],
 					   ab->hw_params.hal_params->rx_buf_rbm);
 	}
-exit:
+
 	return total_msdu_reaped;
 }
 
-- 
2.53.0


