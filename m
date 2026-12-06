Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1284606A33C
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rBlMs7A+;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bz/VUFpI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=; b=rBlMs7A+LY8XyJ
	PNCXFtZdCaaW+4HZb1fCt37xjWX+6Lsa1HpiaMWgfwQi7Z8CzIcZwoRdbViPg9EwCjaZxuBptE/YH
	UToypwXjy1Y4pLE7hZEo3EbMpMpm6Lv+E3fdAwKxpnX60WgCX4yWOPwOk+7i3HyOamQsRf3TQ/26+
	qezC15bdU5pQIt7LBWKY3WZDFByRy8DDqzK0Bj7rI3c6HkbaE/R3CrpNJJTm4MIacUgw2wkA9Ue6O
	365nVwyGp4fSytWtPirmAK/OpQZEAdZkm2T5e1D0aI1K8k/SJ3ZG8lEQ8yZUhp8YgSlhlkCFqoWlO
	uTRdoncxxiJhLPUXnY3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsY-000000045Zr-0A74;
	Sun, 06 Dec 2026 21:34:42 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsU-000000045Wm-44aK
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:40 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2761789a12.2
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592877; x=1797197677; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
        b=Bz/VUFpILGrFik6x17Vu4wcb8P05aN/jaQyBv9iUp6SEZZ+gs4+RlKU0TjXxbDIyIz
         ABQiEmO8Iw0FfppHkDAPqiIcY/Dqfvpqk5G+0B0F70wSJRG1KyKX4cIoUCtKxXLhCKGe
         uMWl7I5z19EZ/vW2T2w0bi5TfEq+wlJXu6KyuV066/V3qFSvvc9B4/aqmmc2DYYIsnJj
         t1PN3YfRbHj5EfTdLUB0fqRtjRIa6EvIJDh97XdaDOKQoocAIPP4xiTfxSrWgTuBXqry
         3WPcVSIhUGZ3ZH53uznQR16CblobpIkzVTGKeSEMgGJNQSZw31LZetcyRMM/57u1U+MB
         ryHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592877; x=1797197677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
        b=1cjZhKooVSl7T1LLrulBXJFEAtnJVwIeoWbU2bQzTGkXQB5QmWeK1UBA4VmwmCsJ35
         ZaUfT9CRVeOsQ9wO6IFEg/Iy/FULjaE/p5gcUIw5IJ0RO0bfuQXGJ31B9bjAOdiZJLEw
         iPMi7VyfLFqm+igTmwKksKpnWxuO9f60yijB57dddBkZR1jI9RjBm2Tan5jAWl/uSgWj
         Oy4v/l+jTt79xIjpZ8WPSw5w9Jzjp3EOJ6m3D2LwyKj3ezHPU7aQsqYhwhquW4QEa4Cv
         Nq4cYFnN/rXZ5u6NHGLQgQLF7BuZcB3hk/mau0pvPsdDtcJEctqWzGeD9CiFMW+VRD+J
         tRKA==
X-Forwarded-Encrypted: i=1; AL+hErHKH8oBEImRO+9K63PSOo9h9HaTzBy4QpGGPq2P5bIcZsGX5nm2iLVBZwhYaPDhC4e/OHCzyfE=@lists.infradead.org
X-Gm-Message-State: AB4q+uH+J70TmgvEo650sXqVhDrhY4WbYYNszi4+PfyO5JbEhcB32bF3
	1a1fV1HYdpGmFPhPZkjr9FPPgO/tNmqt+7rDsmfAIf4eMs4fTOmk5zZAjBIRnq5x0w==
X-Gm-Gg: AZFdTZfjSUV8gz8UIUUli0rq4DilpjDBBYKqTqP7ECwP7UyrVWrxnpSUrfUbPIDTeUj
	4i1ccnne+yfN/+Q/HCmIv7TM3cwA/idIbEjZWRAONn8eiqeXKz/N0Jr2i7dgbUTY38NnXX8AT3g
	nnrUyJ8qoPrZm7X8yzNdgGXxeoeTVPrAysFDeOwWbTr5d34Qt+MovozUs5q7/CVysT2W/16zaEh
	0R9Z1E83ok5o2a7tIAsZ1ybi37aMTrQR/3IhVzYNkOBMk0UCRFgxWZJG7NVJeNOF807yAQW4h1+
	c++EajHTJFEUZ2QpNSevmcpg2HkRw6rRDCq8xeb/aAGx1S/H6qayoXrCL7/TYL+xH/E9e3Knl7t
	Ty5k/N4I0qdmFMKuACKRZzPhaSRAlqrhhRrkMXChpJ8Ixqr2gl5IAZq4iq3OUf5qYXPWAsIlFJ7
	E6I/s/SkkO/4ObUj10+KH+a7AljzTFMKoR7/sdJ38Ipty4/kx3SRtWW/PywU8j09Y8Cf3N4Y/PH
	oBOAt9Ow20sWk1t3eSvGEkUigGakcge0rqyrUXx0Io0cJ2HqFvVkRX3BgzuLEks8QLUl2XP3HYL
	RRCzGXbZZHjtTHCzcMiWwrIo7ATtDjEk+KYCLcbAifuu/2g1Q5gj+V4yOzCmxssWtFQsMu3Yvc8
	zOfyC2hXWfO5ipNZtvJcBEBIlebra02I3b1qRp83QydZnbtwa0+A1ncfZgxJ4TU1L9AaaQfGlo+
	O6ULvsZwDFd1Q+UNfnjISpf/vPqFwWh4k1slpFVlEupEz/hZQvWdeoHVbTVShWv/Iv/WgnhUIqT
	eCLNdg05KtKmUKwpDHAYdl3A0Zsnw0JWX1u/n2Y191wrkWo556R/PZY3ji0mNbpndt01niUUJKv
	BWyInOQmV2YoHf/DotQzWh6fuTNTCYe7ax0ySZKS8cI=
X-Received: by 2002:a05:6402:e06:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6bcc0c4ff83mr4954613a12.21.1796592876877;
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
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
Subject: [PATCH wireless-next v3 2/8] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Sun,  6 Dec 2026 22:34:27 +0100
Message-ID: <20261206213433.2093409-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133439_560296_1D7E3F55 
X-CRM114-Status: UNSURE (   8.52  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which AQL is then charged as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Found by an LLM review (Claude) of the airtime code.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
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


