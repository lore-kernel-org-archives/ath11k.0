Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3E5606A337
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b0uxHzxx;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WN88zpaQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=; b=b0uxHzxx8AG1Db
	+/h5wMgZF4xgMQ+NcXbY68SdVQmcU0JdjSwoFMDaCDgqA9uNximy/eB/HT7txghlNl8HsV1uv1BpJ
	e1KCKI0Ys/JP3lrwJEw46pxnXRQzixxP+cg845U/lcUQQiUvhANpdGUBNITbJhyxIkH7KTBPeuane
	mkW3cv8Bbunj7ChnDgfi/9fipw+r/KRtdsJAt11AGn0gSVrqezOhhTxQ8OpUggmJ9DPlf9SpgI5MQ
	3fDwVOCItAiYVn8K2RX5BqT4S0vVUocnNlsonQemk8b34AaPs27a+tcDNi/2L5fD93s6Slh562PsZ
	x/y1i59JmQzvVbgdM2Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSS-0000000DG5b-2zjA;
	Wed, 23 Dec 2026 12:28:40 +0000
Received: from mail-lj1-f171.google.com ([209.85.208.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLS0-0000000DFSw-2Yuf
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:28:38 +0000
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3bcc2169730so19148621fa.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028890; x=1798633690; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
        b=WN88zpaQVnJLhF8YJ+xbaZ7r82b4GRKLCODVKLsLjrTJ5/4EpgKGY8BJTVI49549nj
         AzgyOcddEUcOYlPfVSTavetJr6Xz9mhXW9s1TJLr4sHNasczBuoUS0MbaSusaXUcEF/o
         VWLwGTaHAvfVMUXpKK6VRAy9BonTucEKHec2Ns2RT4+DuX3ONQkdphUT1j+HjY/cNsS6
         nluyd+0Bx8ee0czbAQbOTfzt06shGYMuRtLE7skGszGmE1kxFTi+7fOnpaXQT1W1dPic
         imyfh7jyIeDCPkQUGAuQzU9GOP1xgnzH6Nl+4pkRGhZX9RQOcb/w9LxKh/PestSWv4k3
         j0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028890; x=1798633690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
        b=Vk39VJUd5JjL+xrXhFBSzm1WRjGEohgSRj76HTYI5WpjUd/lGo7CMUqAsQ7JBVn26J
         o62E9mPq+uKspq70N8xYApMqcNxj0MrYwoDmbpxLkcZ6uuOeKTwBMBdmnjWbt8uYk2Tx
         tVoi7xm03Bb3BAlxZNued34/+B6GUVOaa33ayqQoCxO5QV31FWfxTGqq9LXSqxiz8ycA
         UbjWrUqfvzJLWVtzcHdWhdlT4o83ubPc+9vxNOa4abQl+WWRzqLdXvL2OTPfeJGlBw2C
         gVK4HY+Hm9NU7XdtBRjBntz5YHAHDgOnwV9L01ch2gAxgzoGO9RX2u4yKDeAmuJbMRxc
         u41Q==
X-Forwarded-Encrypted: i=1; AL+hErEmHLZeDvjGn0XBlMD4WY1vHfmnlu7UYQ7U3SnhQerKu9fQ1gcYGeq8XmLOrAWUMwdFC3AE4Ko=@lists.infradead.org
X-Gm-Message-State: AB4q+uFvpyrKlgpAvkgLuToD6i42TausaYwE3AmVYiKf1j0fbWS9vBRh
	93dg2qEUY9525/Xrh+nUeYUwso1gOHf1lEYSd3invB7nPYA14uh0CPznfeVO7qeJY5/xrepKKrb
	f9RXh+YXc
X-Gm-Gg: AZFdTZdjIlGTn6pFOR1biTzL/xKigIKGz5kS9Ho4/wb/QxIR0FGjZR+HN01i6IYyl4c
	DkEMiuBeMtstetOWWrh1iAoWLpsEim2RW1Im6HUgGDfzVJYpG/lOR9ZgYpsJwPEFiOU3kfvOXhJ
	wGfXJ6afOiziO0JFr1WmC+U6qvwPwDXQdWaAAD99a8JaNa3sSJpICMy8l1b0GwwtwvIN3COvKRW
	1I2MOZ6Xq7uWriC3O4e3rskexwmbgctzpr/Qju6UkoxgxeyIXoz8U9r2QTaGLVDCmRtwfdYJnKL
	HuuywW7wR0Ddy1l1MCD/xhki7tx8itJ78Qkb8gDhPycBQNojr/S/fIdp9OByD8b6phkrdiPmFFU
	Dq35vMcdKLE8ZaV/zPTgp2yna+EfPPgAO+es4DU4lr8XA4hsJ8iranz0W/IZpP0MXagr8gOUZXE
	JPq+78TKvOcDBIAiZAHoWPjmBQZQKeIYg0iRgF9YNxNiGHaTJj3cHulm5I0ph27tUQilIAr7m7G
	hgn3M+6rqempaDdeVzIgVpmpCctdqpsHbzlc7RfpDBLS/+Oxr5UHB3QzHge8e5hUkMhy7tDkDX9
	/xNBmQIpNSVM1Vyr53walrPuLFMwnvXHkkIjqnYgIOiVVMFbqZixGVYv0Ter04kz7g5iG2zV/UL
	56rK8c2g4al4DXrVO90EyvMq3j4/ZFFPxl3WbD7lxOQbs73wBojLUSCKhUx1TgXVdhGT5aS8Pzz
	yz0N2piCUDenLr+vgODpSxzSowQtKtRbEssV7WqMpVglqwTO6bwBd2nbL3RYP5GnkANylOiFlXQ
	7xEo4uzXUVBWam5BsuDYNnk/yUCGZggqJiaiVF6cGpq2hV3+5o0hBWbCEqEHFMjmjoo85DR7r3u
	bM5qLbIs+62CMw/1eXU3J6JDHreh2A0kVyO5GR8jC5kJ0YxFGHt6dFE=
X-Received: by 2002:a05:6402:3511:b0:6d4:6896:c6cf with SMTP id 4fb4d7f45d1cf-6d46896c99fmr1270470a12.18.1798028506719;
        Wed, 23 Dec 2026 04:21:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 4/6] wifi: ath12k: keep the maximum A-MPDU length of mesh interfaces
Date: Wed, 23 Dec 2026 13:21:36 +0100
Message-ID: <34904990e8140560388f10ec662bd025da08ff1a.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042812_710824_C1E31166 
X-CRM114-Status: UNSURE (   8.44  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_mac_filter_he_cap_mesh() clears two capabilities of the third HE
MAC capabilities octet in the fourth octet as well. There 0x10,
Broadcast TWT Support, is the upper bit of the Maximum A-MPDU Length
Exponent Extension. A radio that supports an extension of 3 announces 1
on a mesh interface, and the peers limit their A-MPDUs to a quarter of
the length.

Clear only the capability of the fourth octet. 0x40, MU Cascading in the
third octet, is Flexible TWT Schedule Support in the fourth, which stays
cleared.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index ccc5e2d5e24a1..2a007f47b01d4 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8885,9 +8885,7 @@ ath12k_mac_filter_he_cap_mesh(struct ieee80211_he_cap_elem *he_cap_elem)
 	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
 	he_cap_elem->mac_cap_info[2] &= ~m;
 
-	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED |
-	    IEEE80211_HE_MAC_CAP2_BCAST_TWT |
-	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
+	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
 	he_cap_elem->mac_cap_info[3] &= ~m;
 
 	m = IEEE80211_HE_MAC_CAP4_BSRP_BQRP_A_MPDU_AGG |
-- 
2.53.0


