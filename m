Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BAF60A3823
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zvTJWvo1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=DqqPI5ny;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JqKY7gur
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=; b=zvTJWvo1E7j/q3
	xMMrOlPhFhyPTrvYjdzHxskBEnmCGVYSnoe9A7O4iaTZAXd6W8XY2MCvtXMy3PkhemU4ZLfZtfxLM
	5JLpoWt7XHQkhYJ2ck7TWbzT8r1xNIe4pS4tjd4Te753OI1BvxIYcv6XfGoJpd7m+t3ji1RTDcTkd
	cAwHg/gYIHirzvYT32uzUMfqu3eidP7LhZPqYvO3b1DWT2vLm+p4uFkQj5F+z7ouJN5JGM9KnTHZP
	cgmYJRv5kFfsyEK0am4nWOhV3u51SRlHbUgK8zqc9K93p9ZVPecOU973tcEEgwrINpxlGkSl7wcBA
	nZ8fsIZt2bMk4Np4lSvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMj-0000000DTWy-37SN;
	Wed, 23 Dec 2026 13:26:49 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMg-0000000DTQr-48YT
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=; b=DqqPI5nyaxROW82OC51hgjhGHu
	pHf9Dg273zuiTKMSOP5YbO86TJaUDxgFJ1RcAySWMF4Rd2ErZ4ti56zqPoCgAcY25A8nJc+LiLSYG
	Lxhx56yye8v+HAHaUKeiZWasdm3pGmMzmBVEe7LQ6OYkYNYuw5QaPEvUU/AEuMKjv0UHhvVtUyL9Q
	f67V0Y+XjrFyu/bIXAVhhAqooljezrgRblUsh4H18laKFYcT3A8GVjssTQb+d0Apm1G52Vy5vH8c1
	Vn9NIXs8fzB8lsQkV8gzPm8R/0yhl8L82/J1eIccMjWNDJ0ty+1pggLgLJHK6hQlhElJd/VK/8ETq
	AcE2owew==;
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMd-00000008LUN-25Zi
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:46 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c526cd606f0so264078866b.3
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032402; x=1798637202; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
        b=JqKY7gurzheFCurqeCdZ4ADs5Mx+vMxEpV6tCxXEHpzgkEauPRZcv7VW8LzFl4dt4V
         t/nx5OTd5bMz8OB9VM4Vi48usIiBWoRLdoz9Nls0ONbZe138uPrJwGVRLB4YygQy6rsZ
         fiDo1MhhDUAi2T3Z/UrnmNw9eG2HQfodSWMvonfcJ8IE/jzxsSTuenWd/ak/aZAnuFNN
         05xQlrdEFcWhyvw+qYsZwAFjot8BKMPL60vs3HR1kSBj1mYrHH3IhV/3XkJFlYpG2ovo
         RpBTbMdVUhWAlFM5ut3rQ9GrL5D0q1XjfeYHB7otgIbwoxky3TKhsRPm3g6IFuwB1lE3
         ddTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032402; x=1798637202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
        b=oN2g+1UHXRvcoQN5jWWgMsqqgf2CStrJ8rJhkzN31i1GfgBuS9EzMBsnBpRk+wDDrZ
         690Z5SgVhRRY1SdtglgRFHQxL9gwuRWcllvDXbmn5cvs0Woae9NIavleXShksVH7c1cY
         sCjfI+zhm32pmZQDeAmizdSzmmtdaVjDAVUcSYy0WLfVThRoBrMXDYLC2QkozFXE4o/P
         feAC0TaHoOyzEFaQ4PFcFysNxf9eiHVqOxHJ6HyVE7HMkVX9XwuyvhfSVjvV5p0oZIaO
         myHBYVu4w1N/WOCgOb7dgFfeGg47iRH9LDUeTNI2s/zYaCup8ZksDf+lR1/daUwu4WER
         A/dA==
X-Forwarded-Encrypted: i=1; AL+hErGjh1a7zPy6BHD+atJiYjjXqIoerURj9wT8xFoW1xSTw0W8MJnA8o64upG5wT3wegwV9bhrS6A=@lists.infradead.org
X-Gm-Message-State: AB4q+uHmF7sNATiPp+raou98iJquMZjiXwHRD2qTFqBZxK2PSK2EWuhT
	zA6dDecmTQHKTjPtN3QRRfjkjhXMU5xmmHi83oIqzWWGvNxT54IaK7V8S1nn0HQHSg==
X-Gm-Gg: AZFdTZcvm3CZ0fULMkVWSAisYxy62Nm+5o3OTl2AFrQXHmfPUaR21s4WV4tVm+rWslu
	foqNL4IByakqQchirObcb2cSPDr/alzYE53eaemhVRIjKOq+5ZmmMzrNQknIP8tDZ+8eDDjTSwJ
	m3Q8M77VLr4RgWo9tS2DZxWZIwCPqrS6G9tY1u/4bMmny+8XQIUkljOp0Ssl8LsZH+8NdHflGDT
	URfwTPukVbTb+LeCFXasF8KGoqzDGYFSPDNPuvbuxE64Q/5IAx3JauP8zhNEsA3sr/SAWs+TG2u
	JYKOMomo4GiVI7V2AQu449xkj0oeVtoDjwwYcHhtR4gXFclKGsXCMjH/Kl5L+pMQB2hxWXcLBhZ
	JoJHRx112qucjTu5MfhftzhKbq9p2Vo2/BJCE3wbiKhWisjcpOPcRYli4RQ3Wkv4W99n15cCsHi
	QrjcL4sS09vLFxXL/BKXciDf32QzYC3tId1jmJimuhLUTPn2SXnag0WYLd7NcdoFMUlRksvnDBm
	G90fwnIUnXCR2RGgBYooRWRKKqpEbY7BBTgCr7ZVxZpNpZ9rNzZH+u8YSPXQN9tlgw5bh6oGAL5
	GOWA3VPsEkvkxJ6omYa/0DA8Vhr9bJRcQBjTK59bVXudaySfd67xfgb3oCR/bN7bcwqI7tPhAZC
	vM7t8r51UYr5BtWOPOv8GfophRg9k2jfpYqH6pNbTl+Nj1hiE152J7GOKRti0knGNbz5IQGj/Nm
	u0nqJXCAO3QwkY2YLHW9FZipf+4w/mTmBYJ4I21fCLe/+ggneUSyZtspAa8H2v3oUkYCbYFatje
	hqwWWrZgyOCNdiLK6u6cVvdcrrdIndZ/dtQlRYWfiNerb0HGizmHtc5aMn9DGXAsYfGpl/IA8XL
	fQOrOo/cFrD0I1lowd9eFN8ZQOJMLMGQdQ==
X-Received: by 2002:a17:906:c150:b0:c52:5d33:2dc2 with SMTP id a640c23a62f3a-c59ea5e33d9mr352464366b.5.1798032401313;
        Wed, 23 Dec 2026 05:26:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:40 -0800 (PST)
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
Subject: [PATCH ath-next v2 05/14] wifi: ath11k: read the station of an HTT TX completion under base_lock
Date: Wed, 23 Dec 2026 14:26:24 +0100
Message-ID: <0b9de5356548857ce1d8104c3e8418c885473351.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132643_965291_CBDBBBE9 
X-CRM114-Status: UNSURE (   9.82  )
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

ath11k_dp_tx_htt_tx_complete_buf() looks up the peer of the frame under
base_lock and reads peer->sta after it dropped the lock. The peer is
freed under that lock: a peer unmap event on another CPU in between
frees it, and the completion reads the station from freed memory.

Read it before the unlock, as ath11k_dp_tx_complete_msdu() does.

Fixes: 6257c702264c ("wifi: ath11k: fix tx status reporting in encap offload mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index e54e2cc199fd2..82cad7c7c514d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -374,9 +374,9 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 		ieee80211_free_txskb(ar->hw, msdu);
 		return;
 	}
+	status.sta = peer->sta;
 	spin_unlock_bh(&ab->base_lock);
 
-	status.sta = peer->sta;
 	status.info = info;
 	status.skb = msdu;
 
-- 
2.53.0


