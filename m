Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C09F606A336
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yAHcMxLw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=S2RyPmZF;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rB+T1nYj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=; b=yAHcMxLwEetJAO
	p7E3rI0s0UstWLCvZIhp5INqaJgYdhndDt6HWYCSGSlbFEMt0Cio+nQHkDGrYJ9VCKmR7oqTtFgqJ
	q9FDzh7CeJqftT0OdYw7olTVGSv+eVwU1t1I/kwoRz9EynBXsAx5LR6px2Pr65qdMco4CtJDiPshN
	2mXyetnVGGgBsPcGSpn70inUIihWT3sFpbckqAHHkS6o/eg2D2z3+GaZ6Uk6h484TQXgEgV1gQrqR
	yTV7Z5o8IeaxRsfCHVS5ghdzWRzAnFhsRH0Oj5wpy6iMz2StDdajZdwss75pg3ylz+nYuHen2iGtn
	iKRS9WOtxejdqwWZRJPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTh-0000000DGmt-0ewJ;
	Wed, 23 Dec 2026 12:29:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTe-0000000DGm4-3isi
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:29:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=; b=S2RyPmZF4TjQnCOpl7KyGFRfMj
	dgNpOUCia/vJxymHKWyGUUu9RdqCtVUNHju3V5nW6yHHHi7+X712/iomU6qNO7YY45A4ciaF085Yn
	Faz0KIdHRTs7OHMk18fqqczhoAGP6IiFszqfrTzRIXL1rERDFCilTQ7MbwlQgCkQNF49UH4vvuO7n
	HPIGd9lFxM3T/87QVs/Lik7Lk8cfTPHNUxCyjNt5HY2Tyt5DiQ/et2sFzUSelCm3HItRxDgJI9E14
	Z8f4qTtrum/PiGSfMNUcUm6FTheApjjdX+ppIcq4KFlutF40RXMEEX4nVsEAhXY6eK8OpBmWBzmFL
	nMer0uJQ==;
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTV-0000000CCz8-1w0z
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:29:49 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so16910165e9.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028984; x=1798633784; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
        b=rB+T1nYj7is768jPv8xs3g8RO/dV81xPyZYsd3Riuau54kkbZCoLF8ccGc2U9X+cUQ
         KRoehnpF9UepI8qyMOL2nmJrtNRFG3OG/8SX+sH06YKgftg1EKHLv8MsyWSyTF9eorPy
         Ur6CHQtCVqlV6Ku9uwlSI5LCtPnCXdzPXn/IQWRtpPwtp+Hy0j1+EJG3nxJOAPi7278k
         8e8++yl8vBnbglkwBVsoDr9z87tnn2Vmf9s9qAnA5kGcyN3Y4YdsPRD/fub7s0MP4Tdv
         0G7ITd66ka6IDjG7di0HIUNMMwbMf9tVn2FIcHV9Rys5jby6y0tA9L6xpQ5n0fDIxiDi
         D6BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028984; x=1798633784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
        b=aBjJRr/lE2VdMerlkBRsV7mK6Pi7d9u3Z9YVEm8DtTtMFy2Pi4AndpZxl4QftZqF8Y
         y0yt19I80IA8jjNPywBD6dhhUSxxImLsntbJ7GW8Pr5NEXnikePMle8XVVAxwVECnjPt
         zIZwItg+2fJqIyGzc22H3h1WC1Saq2a1NraCWBq38igGz+3v25TMsxmni/P66E2eEeRq
         E2QeXLXD/uJM/RiGBpcuRgpFOcyji03BE7TtVzJSuZjGKBZvXJ7vU4ftXQT1NCiySrPV
         fo921+CQtc7Jop5lLMvvtsyB2LZK7mkn+N1RIH167jmjfiHxyKzvhSmQ33QDZnCCP/HC
         is+w==
X-Forwarded-Encrypted: i=1; AL+hErFjcVonDUkZVOfIPord7kp3gAx+Fg0ByOZAsPXCA7FThcofEGxFbmGIWlvbCX3KoveMTCYXBxo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFvPk9QjJYAdVH1x0WNDCX6C7rkT5VYipSdEnJocguYW+s96E12
	y5OjisT8sSev1FomLpog34vusKTBjwJ5k6GAausSCGlyKSyDn5iazVqGjdJ2KZP5aE/9uBvaGk5
	6ZrfGPFaz
X-Gm-Gg: AZFdTZc8dTeidudtD9B2CWJDyPdVQnRgF7vHnQTKC/ZtpQcuS4Nsd4VdeCJuMr8hQSd
	D9lZl5Jxc7ENEBwmpPKBmd1V0NZ7esPKpVBdPZNPhywL0BQpGNwXoPkRqWIKU7HqUCnQprqwTDS
	/V7CoCUU/Q/ms8qAXCeTNciF1MS1j2vDopyPyXDO4CdleVPoND8V2vAfFarvZntxmW8wGj0tG7k
	LSsTuOvZlKNrnDqBx4k2pxEOYVBRY5LV7MMpT+z0oN3hdyHVFV7z5qbd4qDAFmSJXzd8CZ7/BaU
	0nn4Yh+YdKGWkMBoY8t3P6/ERD+QHBMGjDKliw7wc5uyJr5KONW5KLIEWy/FRbUkdu3+h1xW26h
	C/UrzmfDCSNlYw0KAN7Tiso9jAJV2eEYbD2N7Aj+L30OjvHLmYT81HUF+jWmkKIRYnzFCbrSkBj
	TTURkcBEwW3fGI6bIMJtZJOwmyhKhiLQdZfmC+xrKWUAyfJ2NVtubN7yORe6qxg/ZdXG0bY6dyH
	dwT+vANiKZhz0xZWEh5u3oD3aXWbkdo6ROp4jw/Ce1WegBkAQ2xWXnlu9vTZYv2OjFuUc6SylLd
	LGDypYFZOPDaSAtFj2mt3TPanRh9K4umyfYqPAdp+I5Y8+kjPrQA4SqlnUAA1LgXZUaXLBcuXnw
	OCcQEKpt6ZBFTep42vsiz7jaKKHoUgKI7EMEgBUJnFVG6h3QmJ2GK7fQYxYEkpKFp72UvLKFXIc
	60dm1F6ubgZzsO5N98fx0wgKWpSwGOm4HLAQ5xDGNiNhtDmkoGWq1peX7TxTiP2bUzLb9vj1GcT
	t/tHHz++Z8OyuXdX/WxZqmhFG9wP4Vc13xL08gXWg29Yuw8qCTw1ibtjcVoe1ToCkb4g2wk4TNF
	DDNOFZu5YEMeYxOzETdkw3xsqp3pUDQdeg==
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr3158988a12.40.1798028508398;
        Wed, 23 Dec 2026 04:21:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:48 -0800 (PST)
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
Subject: [PATCH ath-next 5/6] wifi: ath11k: check the length of the extended service bitmap
Date: Wed, 23 Dec 2026 13:21:37 +0100
Message-ID: <eddc0bf9bb4602fe83643ca33eb1a3faaf058da1.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122946_652798_7CAC8270 
X-CRM114-Status: GOOD (  10.64  )
X-Spam-Score: -0.2 (/)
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

ath11k_wmi_tlv_services_parser() reads four words from the array TLV of
the service available event. ath11k_wmi_tlv_iter() only ensures that the
TLV lies within the event, and there is no minimum length for this tag.
If the firmware sends fewer words, the driver reads past the TLV and
takes services from whatever follows in the buffer.

Read only the words that the TLV holds.

Fixes: e2e23a791745 ("ath11k: add support for extended wmi service bit")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..7c39f712083e8 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8159,7 +8159,7 @@ static int  ath11k_wmi_tlv_services_parser(struct ath11k_base *ab,
 {
 	const struct wmi_service_available_event *ev;
 	u32 *wmi_ext2_service_bitmap;
-	int i, j;
+	int i, j, words;
 
 	switch (tag) {
 	case WMI_TAG_SERVICE_AVAILABLE_EVENT:
@@ -8183,20 +8183,19 @@ static int  ath11k_wmi_tlv_services_parser(struct ath11k_base *ab,
 		break;
 	case WMI_TAG_ARRAY_UINT32:
 		wmi_ext2_service_bitmap = (u32 *)ptr;
+		words = len / sizeof(u32);
 		for (i = 0, j = WMI_MAX_EXT_SERVICE;
-			i < WMI_SERVICE_SEGMENT_BM_SIZE32 && j < WMI_MAX_EXT2_SERVICE;
-			i++) {
+		     i < words && j < WMI_MAX_EXT2_SERVICE; i++) {
 			do {
 				if (wmi_ext2_service_bitmap[i] &
 				    BIT(j % WMI_AVAIL_SERVICE_BITS_IN_SIZE32))
 					set_bit(j, ab->wmi_ab.svc_map);
 			} while (++j % WMI_AVAIL_SERVICE_BITS_IN_SIZE32);
-		}
 
-		ath11k_dbg(ab, ATH11K_DBG_WMI,
-			   "wmi_ext2_service__bitmap  0:0x%04x, 1:0x%04x, 2:0x%04x, 3:0x%04x",
-			   wmi_ext2_service_bitmap[0], wmi_ext2_service_bitmap[1],
-			   wmi_ext2_service_bitmap[2], wmi_ext2_service_bitmap[3]);
+			ath11k_dbg(ab, ATH11K_DBG_WMI,
+				   "wmi_ext2_service_bitmap %d: 0x%08x\n",
+				   i, wmi_ext2_service_bitmap[i]);
+		}
 		break;
 	}
 	return 0;
-- 
2.53.0


