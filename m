Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831CF606A6AA
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QVjrCr/P;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XQwHilis
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=; b=QVjrCr/PsQUjws
	23uMbxPpC1EVScK0JkizRT5M+4SXW63FS9fwNu5RxdnoVPCEgn67hmITmwITXulW8N/oc4hB8n98q
	C8mbD2tn58UuK2z4nsRnyTf7sUZdQDgQFtKCyC9CbdhCRR9TEKdxonPFJ9MPjbLw//y/IsBau/A6E
	5DdtGUQLoTs8buFO3nBTiPUfU88ZAWO1b5SZM2ej3BvQHwVHroXhISqTPHOHi8g9J47G+nBrLIEir
	l+wq/c8HFpd2ZQ6aFnZorUjlIezx2ibTniC05ExpCSQTaSq5SbhCM86+BU0fIt6wt+1X6q3D/XYD9
	K6/NHm7wmqwT93IRUyhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsa-000000045dw-09Np;
	Sun, 06 Dec 2026 21:34:44 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsW-000000045XL-0shj
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:41 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2907228a12.0
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592878; x=1797197678; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
        b=XQwHilis6fV8qhgLh9fp+9ztstkfbneXDb++Hk+FQOZYtPauz8ONh5sRdTSa+N1BXm
         9LEjVR3gvlsVPK6pIUhu/ksDVGGD/9tb/tFjgPJjhEjnoijWlY7QOjKnE9Nojz71pN6n
         L1YqmyfWOoZ6gNdxc9ssWtR4phlcRoWFDQTJQqA8UTNd1vpwdZNpePxM2McDyj0mNxZP
         AH0u+/dfK/ncd4oLlAPIL13uD1Xqzt3OQUjIy+9QzTwWahHmgkpwskNK5L/B/M4tTD4A
         7XYHy8Jhs2oe5pHEMa/QGj4/APvCOCp6j6FT+2ecak1KH+uYj+ZjvqA80/mV7i7nzeHF
         pJfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592878; x=1797197678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
        b=K+qIUceVhmWz5cK4q3izmtuLk/4C07brUB0ENIgIJX/pwzBi5Fp4ATHSWejExdZ9cy
         +IC6ApVSG5373y6+T4e/JqsOguyDACb609RV8TLBrpRa9Fnh9I4ZHcKcdLNNJepjLO03
         J0Fv1erEFBwc8iaNpbwgB6uC1AdTUXUjf3hAm+ynGmN4GkQUxKun47IGv2J1n/vIfYKA
         Yl+/5o6V9CpNRKGb6i6jMy8DXOtWVbaekjVVwdZylzG83unWnhK3YYyZhZroUPaNLf0F
         zHK5F+YZ20L7OdA8d34KASIEQ+9NrDTKosmOmgsQbHw49sRCg1erfF2ZCdl3ywaXTmQb
         LDNw==
X-Forwarded-Encrypted: i=1; AL+hErFECZ8VXKPeiNBHZt3Dylyqr7TG4yQHUGxcqZyvr2NFm9qx/wcoWq5+CjrmQqD53LG9PKM79Ok=@lists.infradead.org
X-Gm-Message-State: AB4q+uHu5wo5RgPwJVBZqD/k57ReDfO+MqBvk4CmTZwhmwi8Hy+fUanm
	KL6FB2txDIXy2v+t/nI8K+zxbAFOjV86ecqPS7+4A9O3vB0UHztXFbBcxg4EUvdq3XZtCokvVn+
	tcq3GWKxL
X-Gm-Gg: AZFdTZdE4Y3pmsgu7Bwqq8x9TDgM2HpIeESIbIaRK0jU1UMsBJWzvnamlycFVxE3v6D
	ukgpozTb/IrTH68MMTcoUfKV+AotNWsH6Fgmlcaxncy7ST4fJ9mEv2TVr1ny462Si1fGHFhG/hQ
	5koNzsOg5aSNQaY1SsqNPPZOlokWbtaa0852YKoe3fTfXk/IsJigGh0xFKpQkbznXT6vkMF03Jv
	Ho0ox9bCq2wQk1FKU32ED7E5xWuOPLEYkg5MZnGpEXbSqKekxie4xa9qjYCw+LxO4m1sZt1pD6M
	RlRpLdAPUs2YdUorL9yiPK5ovvAShpntyWmAQCAb9as4FPeVwLsJM280UuWTQu4JPj3S5mW26iG
	5lnn6M3bqzPr9kWG/GMIygoXdpSqBzLIuV8vOqg+Ip79I4Mn2sVhZK81+3VPT4mR1Vi3Z6FfXpl
	QO62akSjjjXVAukac2myP4FcBiZZ8smEVuD6pYVI7O/xJYWEbyPo8mnNq7S8GvSuInl5eokkH9G
	crQcJ4M9AgmP3YrMuc74nNUtIjeHsax8vbws5NO0IFy4GuKykW1XQ5yvzL3DTGLzMBP5qz+EopD
	O+Kv/rpZpLj4iBHunbP2EyMJB/lFBT9DRFwP8kAw1lf+i8QCkGOck5tRTp8K70JG/ale78FjDVO
	pTUkubSOrPeqJt1FDgtzczaUPGctUTzTnGWjPupIU14DDgEpKs6/8Z/KFD+Rfc1oQC4nbMNQRq5
	/znhOyDpW6F8W4dM0tiGon74i5fV4uCFEnagqwT7fZkWvB6FtBCKFlOkXEZADXOat54jiVYym3E
	mDE4ac4CMR3Bw34YEpy0TbfU6ihhYgGMpJZxtQAiB4F1Ns9uGDRzEq1lsl+3dXAKXVDW91MQuIP
	udHTmthfZ1qZ4sNDV2xW5o02NNEStjwC1++3VJf29bMXvJmYjk8efUD1F0HyNHUo
X-Received: by 2002:a05:6402:e02:b0:6b5:646b:2c39 with SMTP id 4fb4d7f45d1cf-6bcc2142432mr4099455a12.30.1796592878270;
        Sun, 06 Dec 2026 13:34:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 3/8] wifi: mac80211: clamp the AQL airtime estimate before narrowing it
Date: Sun,  6 Dec 2026 22:34:28 +0100
Message-ID: <20261206213433.2093409-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133440_288902_5283EB18 
X-CRM114-Status: UNSURE (   8.80  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ieee80211_info_set_tx_time_est() takes the estimate as u16 and clamps it
to 4095 us, but ieee80211_tx_dequeue() passes a u32. An estimate of
65536 us or more loses its upper bits before the clamp: 65540 us is
charged as 4 us.

Take the estimate as u32.

Found by an LLM review (Claude) of the airtime code.

Fixes: 7a89233ac504 ("mac80211: Use Airtime-based Queue Limits (AQL) on packet dequeue")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- New.

 include/net/mac80211.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..ba16096fea3a6 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1425,12 +1425,12 @@ struct ieee80211_tx_info {
 };
 
 static inline u16
-ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u16 tx_time_est)
+ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u32 tx_time_est)
 {
 	/* We only have 10 bits in tx_time_est, so store airtime
 	 * in increments of 4us and clamp the maximum to 2**12-1
 	 */
-	info->tx_time_est = min_t(u16, tx_time_est, 4095) >> 2;
+	info->tx_time_est = min_t(u32, tx_time_est, 4095) >> 2;
 	return info->tx_time_est << 2;
 }
 
-- 
2.53.0


