Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD1660A5BC1
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mYdKLndf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=kFzAdqYd;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=x7pdVIZk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=; b=mYdKLndfOr6EHJ
	nOrHVHDUByL8Pr4W/USsFl9mjSe7EeIeFxFEm/GL5Du6g2Vn2AcRxljWQKtJq8U6b0fY6c1vYX7J3
	37OrSCtmSS+Up46Va5oeMWCgzu94gIWuxYgCQ8hUPj+GS3M1Gjlg5h9BP6k0ZDOdAO/nXXvd8QSAi
	LFRXxJOVrHVGKOiJmLmC3uTb8h2n4lKI/lvbAbqqqS3suklV4NRnNrYXSygdtHE6V75JOzCL8uDjo
	VMRv6Q+sZOh1ovOJec246rKqVDBQytSPbsFi7n2lcWy9k3Jj+hmgg5A+ngftwdRr3+n1bBgpA2x1Z
	BX6Sve4YG7+45p/XuZmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMl-0000000DTdE-3Ji8;
	Wed, 23 Dec 2026 13:26:51 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMi-0000000DTUQ-3qIP
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=; b=kFzAdqYd0xZphVRfC7RlevTtE8
	WP5AU9J2qwS353uby55+o8tA0ePk+27j1ua+trg/PVLiIuY+BpCWtjL/2lLYXoGKmeOuBEES2CwBo
	b6c+qWEyu+mxB6CudY7hKycScKu1gYhxS7t2moi1oWNzRJFw+mf+6LzRmUAxBRKGGGGMi8ONgDsRI
	FK4k5STk3f0co2qK5TrGt0v/H2aV4+C6BIuN5PGM9arZoA6YMnDIzNe0jEhxcolxRAWBwbycmixAK
	pC4Y6Af5E3IVKdFopXkFg/aOHPESmX4ItywdS657SnHCqxt1Zo/cg+Ayb0FimzmOei+BeI2HxgCG9
	1Q1FWWPA==;
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMe-00000008LUy-2xBN
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:47 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c567aacc198so297954066b.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032403; x=1798637203; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
        b=x7pdVIZkMiyFF5T1LP9PZo565oXHQetS0e+Vb/KSPld0ZIsKKKQbOX/CI1ksLY7gss
         +Q9TXdS7imUzo2LDD+Wl+mlC/a0ZPwVVQyP30oKITaT/9W9lCv34kxclXahOD1DCtm3d
         RZVSY8ZZiYDwCXaT7g+LeWxdoNGH32HlGkFgjHrSys84HDaGejgPrgu0BrH5ZG+ZyTdp
         9tt6RKAmciKWFwvI0zTus+NaclzOwPIKkc5QnmipKkCEOA1hzrTPyqcMZMezaWkBUvQC
         m1GOxF7futUyVDyRn5u9uno7fPpmXUqSZ52MkAL9JUzISRJISl6w+c+luIOOCY4CAXO7
         mbng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032403; x=1798637203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
        b=vIT08sRVG0seX0xpAgNDBaNjxE9dMP4MH+fsRXjhPOby5d+WmX4JMj6DZd3Y3fMDxl
         pL0nP2R0NmmiX45WRIVA9yvCu0795W0TyIUWE2+dP0JEU/OXSHusspgAVRttucYgxJJ/
         ruWpG8KUmM8ANfWovYivIKzz5CgJxaqDLO41ziR+TK1E1GIeEZ9pJXLXJO9ZFzZs8cPK
         UOFNXQExNBeyI8vyEc68XiRQbKJa/6iPWYn7Yv2Q1ltgFu3P6KgWX6UzoFicZXGjQPau
         9QSEVxNtem6dB6YREbR7zSk0SSVjOzIXzqQJsKOFP8euvexEk+T9xKMVUhRfsKdSMtgA
         jbTQ==
X-Forwarded-Encrypted: i=1; AL+hErF/D39LAB/PKWk2XQoa65ymIby1fAiQN4SZY71OSX6npl1AHEuRPS06n3RVfoMQQGSCzCPTBpc=@lists.infradead.org
X-Gm-Message-State: AB4q+uFNL/1MS/z8LRvwPdSRlAfdp6ka2C8/Dl6Sk//Lea1YuxVog4Jm
	RTkDcazGQUhdGpHoawxYGMnIEfXvQ/ai8ap6q/jWmjOJXE2W8lgFwr9moOyCDWyo2Q==
X-Gm-Gg: AZFdTZdbH/sHgKTasVV9LZGaItvDQ1/P14OYwoEOZ+fKwgdgDsCoRcaewJ+9QOJqOwL
	WtURAmRReJv2tT5Q/Y/evgAa+0xbp1b+6a8Y9Ij/Msy7i9P0oO9Z4UXZ9rNrYxuKbFFkv5pUIDx
	RKREhW4M8eluJzv3DjWqVZNddmDBeQ146R+xxxklWcmWmBMS4EwYfAPGb5V107rvGWaXWeECISg
	mZIJnwMdDrAgevnLfrK5yYSqfwq/KiQ2FhVhISze6L5BlKiZm7LqO5VqCdDjbqW8VkwNQsEhJSv
	OEO30g/6rI6EtHLkbIdHUoIH8Xz8qFNLlfFjSJNozi8s3EKpcgCzXG6NTKlb4qgRq8lxR70dKRj
	Bi6nPSKnyw0bUsblz47/WvDMmH4nuooqhcV+1zQg8raDf8NextLjbsSogRLSLO4vYu8dZJk88gP
	hUcBrY3cGGg8ExbvwtIqUSPesD8sJs9nYUq/Qqdo9sJBxJJVloMmdns7K62UWHmNkOJzOLcffn8
	U3C9+0cDkC1JrgnLspXWtF7qttMSIikZ24QwpsYhZMOwVQCjacI8Oi488fyHBPqnDhbSUOT/rO1
	+VFfY5jai6FCmsqkGfDrnhCpvfNcT018sFOth22XUAc7JVMZrOlpOCDbiS6x06vUMLz22sCBxir
	ekLr5hwgGjOTc4/cD1sVnki966//o3OjBxLRyzn9m49SkqMZJP09zDbMa5FQpWR3gH3q2u1wzGB
	wuMTCundLPsQIGmIm/4ZnBkI25mdnci6tju9vi0wy6/bcYb3DRvqyraG+UxQdQucDtk40o7MUSB
	LvVJj2ykJ5TQ3xUTxmxPfCHazLuha3rlrpXF4zwnowHLU8ZSiYsOlXsJjFX7F34DGZbmHpxlAOo
	TlBez2QIgQ3OpQHFNeEkqRobAHnxSpeBkg==
X-Received: by 2002:a17:906:99c2:b0:c59:c1ed:e4e5 with SMTP id a640c23a62f3a-c59ea82506amr366363766b.38.1798032402990;
        Wed, 23 Dec 2026 05:26:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:42 -0800 (PST)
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
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 06/14] wifi: ath11k: do not read a peer after dropping its lock
Date: Wed, 23 Dec 2026 14:26:25 +0100
Message-ID: <598f53df9d2acdd9b6a2d52fdb0ea06fb57cce4f.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132644_735767_59F62884 
X-CRM114-Status: UNSURE (   9.84  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_peer_unmap_event() frees a peer under base_lock, without a grace
period. The events for a peer kickout and for a change of its power save
state drop that lock before they print the vdev id of the peer in the
warning about a vdev without a radio. They read freed memory when an
unmap on another CPU comes in between.

Print the copy of the vdev id taken under the lock in the first, and
warn before the unlock in the second.

Fixes: 4c375743c5fe ("ath11k: avoid unnecessary BH disable lock in STA kickout event")
Fixes: 710a95f95586 ("wifi: ath11k: Add support to get power save duration for each client")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..2ef1714c45973 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7546,9 +7546,9 @@ static void ath11k_wmi_event_peer_sta_ps_state_chg(struct ath11k_base *ab,
 	ar = ath11k_mac_get_ar_by_vdev_id(ab, peer->vdev_id);
 
 	if (!ar) {
-		spin_unlock_bh(&ab->base_lock);
 		ath11k_warn(ab, "invalid vdev id in peer sta ps state change ev %d",
 			    peer->vdev_id);
+		spin_unlock_bh(&ab->base_lock);
 
 		goto exit;
 	}
@@ -7906,7 +7906,7 @@ static void ath11k_peer_sta_kickout_event(struct ath11k_base *ab, struct sk_buff
 	ar = ath11k_mac_get_ar_by_vdev_id(ab, vdev_id);
 	if (!ar) {
 		ath11k_warn(ab, "invalid vdev id in peer sta kickout ev %d",
-			    peer->vdev_id);
+			    vdev_id);
 		goto exit;
 	}
 
-- 
2.53.0


