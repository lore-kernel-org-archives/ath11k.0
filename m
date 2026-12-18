Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BC4606A685
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vM24txeb;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uPMAVKkS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xc1m9ABxHqUNhSRK2CYubo/kKF4PuxvGWVRvzALAed8=; b=vM24txebeUjZ70
	CylMBRxnqPnjFAkcka7DB3Fj0iL4JThjikt+/fuQRUhxR4uVmpe5GGSVX0lH5V//6+M/sR+tLOWOS
	2uUUNsBlt2yaJBARxtT4PHM5CmayekiCovkA+ojCXobRiG1b/6mVpUZY53Jf1eztsCQcubseUnWES
	k7U2PTzo/0Szqfurl0DszfdyjraZHPr0vmZkJqBPinGNjA7fiews5bSMJAHfT6dazBvU3v8q9uuuv
	34Ml0tslR21KR/zPhHTa19j7edGaKOvJeBNBvx5vmwxowS6Gk9cqvX+mv6lSXZXfI21Q/aCZn1rtW
	LeM1LP0VVg2Ox1qkwpZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaYy-000000032hM-0E1U;
	Fri, 18 Dec 2026 16:12:08 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaYu-000000032gK-1KYc
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 16:12:05 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c5198302d38so339479066b.0
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 08:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797610322; x=1798215122; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xc1m9ABxHqUNhSRK2CYubo/kKF4PuxvGWVRvzALAed8=;
        b=uPMAVKkSbOXNT53ifQoQS3gbKZ5YO/QyhI7eZK3bpwpzFSZnOtR+7j91O9ux00Gttp
         WqyEG8zbcw+eOagi9z2B50VnpCpteIGlp+hxfRWwwvyDuqGIh2itev606t+nCxcOR73y
         2WmNPHCJtGjiVr1pxsA9kCBEkwcLeXWkOhVyVgoNW1PYfU67E/OZdqk8liqb5bKs30Yb
         +X/1IpQusDnfTV0BpkkgfOPrgD7vjvXZ2FlRsccQgBljAu0evuIPO5raTor3f9gg13bx
         3agqXVnl3HIpgZVvitvVhabndaGBFmfMljli9lceuC/AIBjpOQSyD/+6kwCq1UGa6poH
         z/EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610322; x=1798215122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xc1m9ABxHqUNhSRK2CYubo/kKF4PuxvGWVRvzALAed8=;
        b=L47mmtRWRy7APbVo/aHmO+XQG2v41GUlpXxwjd3eW6soP2zi9ddYBe0ztYnDWp83Wm
         X3U6dHvERvI9jJbnZJM+f5gq6jr1fesnl74ELQyVnvd/ZtiqiVnM1Tw2ehm5toGWUQql
         V9/ZkQroPQxjpSfW/cNyAsd6mMUVYLDRIBAcmiFlazZzFhawadEZU3ZKqwcMeGZozbAt
         B05OGsTrPS+bJCUZ7ic93nZJLwGbbqhUlMyBS2Q7aWTda2kau7KFU96CiEZHc9/2pTDd
         nJGdQ4phJEmM7I+Zic/K+muvVDr8pbwnxLc93anFuxaG4E6ZJXURDviAjljNJspOQ0MN
         xjyA==
X-Gm-Message-State: AB4q+uFnh8MwidT9oNrX2121EheNDu2I4nm4OfeLo4CQZytOUrndyAGX
	tDf/nnKSjp9aAqkTGMMLTyS3PR1GqSkntCHSrOoPM3ntKGQh00mIiiT1mfANfGO13A==
X-Gm-Gg: AZFdTZfA6ZsPhnsLAY3As8HYOVbtDUCVzRVtneLuB9H8HLVMIM4PfaQk/DWwBHJqqbi
	tlgkpcRacaRMcvUu2ekYEVngb44PL7GZA81l8UYKDvTYF2x1VwvffU1Sp8ZJYEkjjVvLMjV7HhO
	rpvGFUtXuWoP0U3vtRMLiThRIqlmyVhET5mB5E3s0yS4TdSe8mSGhR8MSbZHRMLHi7VUzdXZhMn
	DQ1Hg6YVi73TxkPzYaXVCg1tTg4KnbKPQCEUGRUr7/FBuyt/dwBivr1T0+xkvcj202IADGsR2rH
	54h204t+MZr14hPezTBe7Ci6XhSHqLxiwNFC/zKOSs6hS/1eOcCTzDZ4fP/mTwLEOFxQQDoHhX1
	BiGyUdyXTfiQm8cssF6H1fuKxJKYDkFhsc98bC7f8uT9OuyyDX3ssP8/w2LFslCtexL+a8xgPzz
	eyFBUahqYWQeC0dK8i5unvox8vcZ/vpaBhWuG83ho3hs4AkE8tBImxIGUV7T/uy5Tcln4wIsb4M
	m6MhmE5hoG0oalsvf1PKFJH1aHDARfzG8i9cu+04TvoYtdwb98NCZcv5HXJMZaBsFsM5O4sJEGO
	gghpnqvWi9X2s9rcWxzPOrFJ08wpF0moKlTnxGRXFd2PeOKtv0MneSShRwCLP7NLcUdsNi8d1L2
	qBVtsXdgbqwFDDbwoPc6fZgUnL6cnM0pNIvl1cnp10REIqsWty54p1qGr+uSjK8kvKelTI4Ps5G
	AQ14PzGL2TZ2/V6rQ4Jhutu8dag7zj7rq51JZ72KBucav3gMbemoq78y6RrPOfd1ichEGSTBhSX
	Yr0Pffh4TZ2p5skSjg0R78tYLi1Dpx2FUB+NwuT0u94HJzyhCflRVgGMWE76nAWPcQORte0cXs8
	IEiXvM77pmD7WfMMuPSUyd/EH4zBwgZ9U7M=
X-Received: by 2002:a17:907:1b29:b0:c55:8f9e:ad18 with SMTP id a640c23a62f3a-c56a37006bfmr453039166b.30.1797610322158;
        Fri, 18 Dec 2026 08:12:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm272312266b.57.2026.12.18.08.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rameshkumar.sundaram@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com,
	sven@narfation.org,
	kvalo@kernel.org
Subject: Re: [PATCH ath-next v2] wifi: ath11k: replace a pairwise key in place
Date: Fri, 18 Dec 2026 17:12:02 +0100
Message-ID: <20261218161202.1403160-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114225905.978606-1-julius@bairaktaris.de>
References: <20261114225905.978606-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_081204_367210_C49D79EF 
X-CRM114-Status: UNSURE (   6.86  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026, Julius Bairaktaris wrote:
> mac80211 replaces an in-use PTK by calling set_key() with DISABLE_KEY
> for the old key and SET_KEY for the new one, which ath11k sends to the
> firmware as an install of cipher NONE followed by an install of the new
> key. Commit 97acb0259cc9 ("wifi: ath11k: fix group data packet drops

Jeff, the patch still applies to ath-next 6c17058df513. Is anything
missing before it can be taken?

Julius

