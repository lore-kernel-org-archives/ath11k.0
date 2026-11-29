Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36703606A31C
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 22:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qbpy5rQh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDp5aDbq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9oq5cc525vLvQmxH7oyD8P3JFj3nJprfjUcPKwTY0cM=; b=Qbpy5rQhawdRwl
	THcg9Lu6AvuCKGu0vkRWF+R50GOxlf75FAizd0ygltEmrhGGwyL47+UHokKNsqnVqEBirGl4OnB/2
	w5kDmpAWOqcH2mjb6frx0BBNTQ5v9ThfXGGQQrRW3xftXVJyrHVXwkL2vp0N1GAVT/eGXZxqIV4ZC
	RxBjBDd2XzJBLkCyAfwWXYULBH0j0qagb2kspSXikR/TsNyoQ6KyiFhgqn4dH+RN5wSqFaANr6ykY
	oJ27RrELEGTQBvVNX5SSBg4ZSYmSoAuAolu+6si55gW62vnXbTEJW7pl0sunCVNzdqhQL1f/qO4jV
	wK3W2UZH6qO8HYCzaZaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXnct-00000002YjS-3g9s;
	Sun, 29 Nov 2026 22:44:07 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXncr-00000002YhW-261Y
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 22:44:07 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so8464782f8f.1
        for <ath11k@lists.infradead.org>; Sun, 29 Nov 2026 14:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992243; x=1796597043; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oq5cc525vLvQmxH7oyD8P3JFj3nJprfjUcPKwTY0cM=;
        b=JDp5aDbqjga7OBV9VB3gF/AYtr8vqeSA0ziGGdLmD4CRL5irVCS+1pY/0Mr5hIL0V5
         C/RzVx6GCXrnuc1q6284/jNqcGzrJK2FDsWFv3L2C4DdBH49VUrMIg2YzRupJYnL/pyt
         6PqSwbN3l1QeT1v0gHnaOdLboVLl4zNhx1V2ktUrsZ7UjkdsUUjUdJRt3BxUzSaPwyTz
         1MvME/wHgG6K4SCPrFz70TL4Yuf6GeeSHNsT/n/YSn/ksy1V2h96oJoO30ZKtMv8UJp5
         sGeoOEmokAjVkChHLFemnRdQ9dDXnl7vTJKljg0g92oRhfqi49bw18hWg9avCDpn7g6R
         7qpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992243; x=1796597043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9oq5cc525vLvQmxH7oyD8P3JFj3nJprfjUcPKwTY0cM=;
        b=NaMdm9uqaSNy/hBZNyzQcXW75J2Xm9UKxS/yBbUS5S8fK6wYDebj8K8oebk5sFSxwn
         ldCadQLiVSv301sja6qrLXTS64GyVfGivecOk5l4CD34h9QVBUYLIkg44piCUEc1ZT70
         zmX5dMMU5BBbdepShlyV2ga8aGE5aibWYPMSOdrgJplEsO8GzdaZdaYsrgSx3uoTau+0
         CAXcWfHcqhiCkt6qArBY55wSVRMd1KHo39pAcWxcShyoysENFugffx0LBJw8Qfb8zCaH
         c62CaCkdSy1/BmrdcYXoyhvRsmAMxvt7RhUgyxCOko9UBAX6h96xtWN93ew4Bfci5Lwf
         UdAQ==
X-Forwarded-Encrypted: i=1; AL+hErEhtAmexb31RF2DiCrQcMRBsrgw4dItprrue4POrOT6cUwNsrJk9R5PiwsvCbAz7YUh3aeg7vw=@lists.infradead.org
X-Gm-Message-State: APuU4Z+WF9lZcZASe/g78kqCltTh5CyuaCZN/m7JcGnSNI5bc9g21ItR
	a9vlB5H2lluJIwERVuE61hzkPjvLZCdClxdOKU9XO+KYoM5CD+APSo2HNSGLoLVZmLE=
X-Gm-Gg: AZFdTZflyzOJK0ACU+mG0di6ql7r/v970TAnCKliAdams1CpUws5Ur4/U+tSD1nUTQA
	7K17EgtPwuou2yPKNvrbBdg7pkZxCH8QE7MdRa9k/CxDuwWJfXbR/BGnrfI/SWghCi5MlUu865R
	dPFjS72/9OkCEDsY0xLzqbLwAyjCe/ejEG/oXuVViaatDRAQsN2B2auan67T4MIh5REpCTTXiuz
	Gk/ltR3l31lEeFn45yyiSTWx1ODXOzkurJrH+qDcwg/oJpigzLfoH8ske7O6Pd1Q1J8cXE4Qi2H
	RTz5VxWvJ3Egw0ruLlhA3tQPyYd0fGf3aK1yWRa7+sLvbmNHKBepNxiLD6by5CICSwgiFMRXkzW
	AOD8Z9PmNMMtN7da++5EwEyoEigwQ3XJBiS3gckKoSJt6Xv4AH4Ch3O8o5JrhMKVhUlpYOI+c0m
	V8cMl99xNC0V5af5gTQpOObPP/2Y+aXMFlnijtrGB2Ai/rlJ06J5y0/7K6gvTEwEw2NScB0fBNR
	BIJPBHTbDbYqtzXBPIVFZwwFn/Bwc5YeN2g0U+Af7XpZIhoXri0xG0FsVb+HN0rPUCcNd1aYaWN
	ebjKIHrikGVGupQ5Ha4cO6pv/bch9c5LJXPVEhxcN5x/aCsZGSoaju9ACsP6Nw==
X-Received: by 2002:a05:6000:4027:b0:4be:385b:afde with SMTP id ffacd0b85a97d-4be385bb1c7mr20467643f8f.46.1795992243530;
        Sun, 29 Nov 2026 14:44:03 -0800 (PST)
Received: from unicorn.lan.internal ([2a0d:3341:b894:4600:8861:5ef2:57ea:3308])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm50695355f8f.45.2026.11.29.14.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:44:02 -0800 (PST)
From: Giuseppe Piscitelli <ooonea@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next v7 00/10] wifi: ath11k: airtime queue limits, airtime fairness and a driver TXQ scheduler
Date: Sun, 29 Nov 2026 23:43:52 +0100
Message-ID: <20261129224357.744467-1-ooonea@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_144405_553760_6467D34B 
X-CRM114-Status: UNSURE (   7.44  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julius,

I tested an OpenWrt backport of v7, the three TX flow-control
prerequisites, and local adaptation and review fixes on four Linksys
MX5300s (IPQ8074 hw2.0 AHB, non-CT firmware
WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1). The base was OpenWrt r33416,
kernel 6.12.118 and wireless backports 6.18.55-r2. Both AHB radios on
each node exposed AQL and airtime fairness. All four restored stock
after the test.

I ran two reverse TCP streams for 25 s directly from one AP to a Linux
client on the same 5 GHz HE40 BSSID, with RSSI between -48 and -49 dBm.
ICMP sampled that hop at 5 Hz for 21 s during the load. These are p95s
of received echoes and receiver TCP goodput, one run per condition.
The candidate ran first.

With a 180 Mbit/s target
  stock       169.8 Mbit/s    598.10 ms    103/105 echoes
  candidate   180.0 Mbit/s     13.94 ms    105/105 echoes

Uncapped TCP
  stock       348.7 Mbit/s    543.85 ms    102/105 echoes
  candidate   380.7 Mbit/s    102.40 ms    105/105 echoes

The stock uncapped run started at one RX spatial stream and ended at
two, so it does not establish a throughput difference under identical
PHY conditions. The paced runs showed two RX spatial streams in both
snapshots. These results cover the combined backport, not the separate
effect of each patch.

A repeat after installing an official-ImageBuilder image with the same
driver gave 25.02 ms p95 at 180.0 Mbit/s and 61.38 ms at 307.3 Mbit/s
uncapped. Both returned 105/105 echoes. The installed firmware also
contained newer LuCI and PPP packages from the feed.

Codex helped prepare the backport and test harness.

