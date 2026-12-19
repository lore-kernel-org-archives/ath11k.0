Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D787F606A691
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TN2FBrai;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YErveC8v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=; b=TN2FBraiAFdtvd
	soOnMV0MZHPpWN46sl9ivOnu160yS41V2D3Nrn0GzeoydGEBJV5QMxYsLb/mAwkXuCbQlAX9l982C
	Bnp5GxSx4P+XP9vTG4SC2YsteTgsgm64bA0c0bOQ78E5rWclQQcj7Z9BhzfCLfEi/tQGEYyIDZQeU
	X5WE4qsmaZ8Ldn4H4MDaXJzy0I9U9DZnKrpVngxglWFqKDLzCxkYd6j2x9RCUykwTr0GdkeHakGjm
	jphH25RUAAiOC4ZwuvNB/2dRZDRaJeidNlUfQutBI3qJbIoMvnK3l+N4PSj3k2Ts1Lp/iwF0Dp2w5
	hTdUHENLCqjRNN56lK7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAV-00000003oHc-1wPU;
	Sat, 19 Dec 2026 00:19:23 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAS-00000003oBJ-45q3
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:22 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2695371a12.1
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639559; x=1798244359; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
        b=YErveC8v/q8Sc2v/uSkX9J+Rg+Z8DSzZBTEXqp6CCUcUVWg53xY5f657xvjtZGSM1J
         lNkTm2h2SFsy4n078yTmi2EqhVB//XusV/dBZk+1l0Efkhx3xfTUpy87w+fqDzfv3Qwj
         yHDDc2d1ciwzDRFRlDeTSPES6x+NOy1hYp3R4N+SFiFRqpkUqhuM1vx+J3TfrInWiJse
         sQIQCkniQMksr74HodMxJRpCg7TVPh/KloNey8RND3V7ZLq8Ic9dC7uAm9xRHkBLmo1M
         fvE0+PDyodEVlLdbe5Tmvk999OFVho3eKYzcoeb7NEjfnAXXhTTdLyfAd+ym62xH0Mfc
         xkzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639559; x=1798244359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
        b=POyXwaicwp35Fx4tTGetyjWUmAmgO4oqHKXJEYhRsYqdVJzzj+/B7il+uyFyBWzaez
         vW8z+DEyycYpSQqXNEM5xzr1nHjZ6/aaTfLyMI10UB+jSZ+aYVNtTw/xLLIx1kEdaYR9
         +rPZi6Ut0yo2x3PVfSXY6jVLeBLrUp0Ze7+ppBCJFA1YBSDcNrxqBxx306PXHIX+QLZ6
         dhGtt6GcPRnzaF5gVPGqiQezlulVhY19o5PClWf50P+OmdpXPuggjsbgYv+VtjRR+B1H
         el7Jclj2ikB9Vjs/G3qB/UuPzbVswI0cyfqeLYWhCuu/4MeNMbQ5oJtqQEz1Q9sUOilP
         8m/g==
X-Forwarded-Encrypted: i=1; AL+hErEMb7hujOOcV4o5DRSW82YgRBN0HN/IDV/30IrlS0dAm52nysONiKgXXb8sDyaQ/PP6NnJj3sY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHIOgHuWsOA5Wd2UaS7H9p7EGNaOuyTIsCCpXPVq1HtLGrL+cMM
	wNfo5wT6cX8AnNfkqtFzrK21f+fH5ADUV6fnpT8AR0J8cOaP3g05+sxWd5/YkctPFQ==
X-Gm-Gg: AZFdTZfTjOVnyZeW2S+GOphrMvsvyRi/TBGLWpifz5cFhaWNdpEJFmgrkzAC7W0ex/+
	T9DbhAUtQKBpV+e4p4qAPWSCJIdDWuQz8pibSeZ8002DwX0bNGvzAi4WWOUC7XQGSFInOVJ4VjU
	NLAcroiW7b7GV5/Iz+pCl44pI8YktxFKkOscHy1G+Z7hT1VBx/JBzUoncml5Q1sAb61mT2sqK+Z
	hCX/BdLcxXG0aeDaVH8E2k7Vr0Vbs17d0VVJpdgk1rEXHnUZs03ySV8rLVvOwt8zIgJz9JMKoo9
	3lURbR8oCIqXjTyX4spiuE1WOp6tX7+4N3pyxEf6mjZtw+IuGl1VlrtFE909CAFkEaC1CBxXyuS
	D5iQemYNY1qPEcFeZI7RLZi0AKotg/MGfQ3FiveKZVVfPzZBxcdjtKo5Jalfi0ih6bfSmchxQWK
	cJ99vb4SwHu+wrwjld8zfn0v81enVUMFa26vzAJD0fBsPPrMeBVcl900DAc3mw+vqzdveAx76of
	t/B829QPqRQgsNrSYErOP5MeZZBttw1+6RGVCeAD2aixZrVi7oHZna47gGX2mh1AkiFND+vFcXp
	F1nkmA/FC0o6WlWS3HQ9h9ETG1KQ1tuNZDEFos5fZZsCC3p3GL8kRKVB7kVQa86mzRlbXv+Qq3X
	b9qjNBUqR85/SMtbKXaGf3ydAIgovXPqP71F2txtJLFWyjib2BoBMA60aRIDiTgPNGQbfNjuuJS
	mDnlbJKtAYONiMXr4dwuS+d4FQ0s792iYJmRxD7wUR+l4IniZh8jLNob1/vXxOJWRWVF2xeGucO
	LjaWq/HHIF99OMKlFIKwhxzKR6CTQT4a2td3EcpTJ2iC/G4ofaxg9U1xrVm8dVEBvxvAip4ZxA7
	g55YxGG9lcA0ZswbWHMMhF7p7RM2gS4FEQ==
X-Received: by 2002:a05:6402:234e:b0:6ba:728e:2d1f with SMTP id 4fb4d7f45d1cf-6ce54a9d7dfmr15018a12.19.1797639559020;
        Fri, 18 Dec 2026 16:19:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 3/8] wifi: mac80211: clamp the AQL airtime estimate before narrowing it
Date: Sat, 19 Dec 2026 01:19:06 +0100
Message-ID: <20261219001911.4120896-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161921_039265_D6A0198D 
X-CRM114-Status: UNSURE (   9.55  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v4:
- No change.

v3:
- No change.

v2:
- New.

 include/net/mac80211.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..241fa53a75ce5 100644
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


