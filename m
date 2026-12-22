Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C10E606A6BA
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=egJQHwFy;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PoqzWbMn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=; b=egJQHwFyAvIh2c
	p13vI83HDaSvtj8sCXOPZ8Uz4Veem1H5xzbTlwbj4II/p2kHB64qouptc6Qxn91YpbWkDHhlUhY1x
	pSwrQH12L/sXHaaGy8cAaRW0uxBof9QpDJlI6Q344BcHmPSONJxaSSESs7HmbUTmdfwNHAioZqwyb
	e/ChFOj0sT65GXgh65sYY5niV7ocu6f7VXyXMwsNR9ycpIRZgbmkOZb9HucOa5IhpnFdtQ4Nc2fh3
	UeYwSkb2ahOiEr6uhDN32T7iM91/F/oQYOVsTbvHzveBQXmXmfLTiizSgUXdKc55rdgPvrbkm5EV0
	cgMEOYFbNBOuupMgGrFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg893-0000000Bgoq-1aZR;
	Tue, 22 Dec 2026 22:15:45 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg890-0000000Bgkv-2l6C
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:43 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c566eb60272so212538266b.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977741; x=1798582541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
        b=PoqzWbMn8mlWTaZMkDJDC6u0AQQ+pkCZMUsiQvqU3bufL18xl9xxcmzQI4fKtzhm8i
         IN7DwMLPt3U3rnfvt0tQtz4st+aAToMMU/yIkC3RWP7dg8SD4zObKq2YYsRjsUZhF2tx
         Txg6QOYOfqfMW+e1DFTKzpstRZcwl3B+YfpeZQ//hJ/E87lqVIw1PyOt98TpmRCAjizN
         Lj5QfiDVivpnDX/9B6js1REkCy28DANSutNpp/ddsywZco8SKWuVbBgX6vXg4vYPYeFK
         KITGZGEqcJ4m6UbNV+WVwdjrvjRGtqrsKhClHYoAfXOoN6EYX0SwC026r8isAeVzLv4I
         /uyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977741; x=1798582541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
        b=AbGqB8BwFN/c3zbBb+mRhkDuN/pvn7ix7g0CbN/wUr4p8auXLh7Zi7kh7M+nff2VWy
         jKQcybGXVUJrFtVyk3Zy1RiB4wKWlQYnzvs9p1CLOthd8TcHFzUNQcEfY0jqdfXBlu7R
         /J4oaDUDgFtvQ2KLdFMmqejFsIfzlRYKg2GkuOKTL40aRrPI5YcFvklX6nRgCHGr/ikI
         7PXjGV3/prfE0ssNH2k82S6ZGEjoTke1RcJBfPlJnZ/PZHKlRvTN7hCJWKXm2kWA5b5Q
         b6KdTB0r9/4WM1TMIwB5zGbEQaCuqX9FGjuizQKVYjuyCCUbtxzOy+ZRcO6maq0bzgAW
         n/yw==
X-Forwarded-Encrypted: i=1; AL+hErHlIHhAJF4vyRJ3gUh8FZl9cOmhJGVwpqWL6xJGnhp6dIsUb0ug7FAXn35lhfp+bTu8+IHAI0U=@lists.infradead.org
X-Gm-Message-State: AB4q+uG/mUJMMqhksUw04nS6mmFoWaHKxadci/wKsp8isb551jyW3eYv
	RzR6t9xxiq2HRISQjrNezKqz9/w8BVXdGkIeJkyeF3brVhM0UGdc6DtpFdfIDFD8Fw==
X-Gm-Gg: AZFdTZe74W06fTLNzi0VSCoIOOoCp8v8TBi9FP7YtwpT6t8fxajqqh/6A3zWJfUjO+k
	eBAvd7CoSnXtPr4lLExDc2vIkZHGuFZAKlZQ7m3gTb6KjGuSQQZJTycJtvoILchPv831GL5oQGS
	UL1bOxb2Pni+HBlCnZ2x++ZWSsvMYmi3d4MSn4gVE8vS24hGSrk7AW3Okgmj6o1qkX4PwjNCz3C
	LSPxS1fTd99rgGigJg8LSc57ehiSLn9lncMXh1eEZYQLlvMc6bIXXR5rR5UvDjQ4jZNk9D/+xVU
	kdGxk+92XDHGRkL5ziLX39DpJVzobKRhJmPqCwYPsUfPGoC+hdceBojFEmBXo0qNh/Ve5uKXpPm
	tB44C4Awrxjs8Y/jce5o8m6JFdU4o0qtOtl6IKrHQstok7xqjED9kTggYrmTnPv/aXT+S5AC4sl
	0zgf0+sKFAKopi2mif7XTS+oWg47mJji3kcqCXtQPXXE7SJqjcXoB7Xi6bPm0zR1DuJyG9IhyKP
	PUhGVNqCOpIOZ8qZEsL5gfcZaiwx3EG2hnrYiV6IyqCQa+66o20+t2h8hSGgCitNilrBihJUIZz
	S5e2aL8vtm7SEgD771SV5pDdt6eo7q5Vbx0JyBaj0/kAfZf0MndSjbKI6D7X35z7TGhbdX8Ovxd
	gMum0shUmhSOL98Tttiiv+3DbwsIKZMToO6QuURO+tXfD+XLqDykEme6AdTASWFuF6S897uzvr+
	uY/lYv+XFY9o8abJwl6Y7TS6XpX6oZdkT2BF+edlqNV4ggZAmuvs22g7Ki/tDojyBdyYCejYLgq
	SMbPg7cqoH9oLfzbRUaus32dkb8we8D0wPEuHNpViD45ZC2s760Ret4tBzkr/2eQpAi2tQJ7YcQ
	vKuDSro35FpVAFEje7F/ggzUjEsL3uY=
X-Received: by 2002:a17:907:3e99:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c59ea7d3b51mr270071366b.9.1797977740717;
        Tue, 22 Dec 2026 14:15:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:40 -0800 (PST)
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
Subject: [PATCH wireless-next v5 2/6] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Tue, 22 Dec 2026 23:15:31 +0100
Message-ID: <20261222221535.3685834-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141542_714314_C81CE7DB 
X-CRM114-Status: UNSURE (   9.63  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which is then charged to AQL as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- No change.

v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0


