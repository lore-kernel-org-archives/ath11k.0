Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB72606A31A
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iMw2colT;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eQYVXSrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pDBc0GVQ1mLS/Hb4JlCX6A0/qpT5R/TO6hgo3SS1+IY=; b=iMw2colTzAbkyt
	/emw3tUbjcqaYEHyxhdL/6GnuvT+rI6ilOfCHD/aB+2Wj+yuVzi1i2H4/YWyU31kDqXgXKhbqhbs4
	OKsng1itHlb+0HZaEHYCze3aGHWtRW2HonqCZsVkHLVBL4uFrKL49NeqDhI2CXRmTxQXDy3d1Tjpk
	zrgmPag4/aXhdd7QBIDazDzexYQQ708ZzFdlTt5sRrdAlu6jBJozZrO9vxs7Pqr+Rn8OuI2iSTOkg
	h8sJiIH1iuwtq1zs30l6qAZ7TD2cTSIS/irOOqMKdt5ugKTntBH2O4IxZri4bZDXpMtTHHGn37T0G
	ndcoNrWdTWTiesBnO7xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhY2I-000000009iR-2wzS;
	Sat, 26 Dec 2026 20:06:38 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhY2F-000000009hn-0EpM
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:06:36 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4896789a12.2
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798315593; x=1798920393; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDBc0GVQ1mLS/Hb4JlCX6A0/qpT5R/TO6hgo3SS1+IY=;
        b=eQYVXSrV38zE4GHIqRfA4+e1VNZp8FnxpwwJ7o1vNXwKo5Hv82gH+2hnv7K4E0iDm/
         TN/PqWZQepvv5TMFS3bCg0KwRczMg/4FL5mDeCayYK8woEgon5MKuPdyKqVEmNdY0wSr
         NPJVRDWdNnf4Q2rXAr1fs1uzFFpW6z6o4TFK8rH1udrVgdJHgrRMcMEqLIfVdYiZ0XW9
         LQkC6zO4oIiZXxzQgvSEjD/OWRmj37P3eVM4b1VO6qan90yYUUHOYcSroXwcgzySnkGG
         rOsY4fB3PlBmLvghnzaFmEe0K0A2fnO1WvuKqErVd30qF95TotUBydIQK8FPgjszZ+DQ
         9P/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315593; x=1798920393;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pDBc0GVQ1mLS/Hb4JlCX6A0/qpT5R/TO6hgo3SS1+IY=;
        b=pFKFo1w782H4RAUdGX2+a7dEZ30fqWh4p31aNLebnOGwAEiwo0sDTPQjrZSLD1clpU
         hYe0WdSXBGK7mQYfl3tsUtplDYgO0k5/DVC3zwyIlFPrJ/H6a9RkfOkvObgO0de/6FLW
         BjtWQJ26CXXmoKTUhQSJzv7qbmGEJV/kMvoqr6DqwiLClD3vVVMEpiljTQuraKWHLdLR
         fmpslW/xlmwv+lZ81uMyPIWmn7wwYqq/LcbcqRi9QwmJS+84N2OJav/r8ZzG4654eFR8
         /6Lvh++oFmedXwveMN8zqMXViXnYwBwihQ4fdhbvk3G2ROSnK+cE78WeDRlf2XgUKHvI
         hINg==
X-Forwarded-Encrypted: i=1; AL+hErGb4kn3uTdl1nUmle5HxZKIfwWC4ZfxCjryJkXPA3jqdueX/5R/68w+ACYIXbLfboVU6TbsB5s=@lists.infradead.org
X-Gm-Message-State: AB4q+uExZfpxUhRb5uOUR0e78kyOXxaWHN/urPhAjH86juvcZz4TlTsO
	ucFL6YHnYU21r+PrAwJ1RcsA+FI6Ks9S5nFi0dpp6d4WoFupgj+1kWePnY3cWMHUeQ==
X-Gm-Gg: AZFdTZe9eegYMhOF+D+vlN7U5Yhe1D0fxiKdRFIVK2P+xvJPMv+5RZZGod68kBIf8Uf
	g6xcv6zABX3OEfX7NQXyd9JDNMs8y/Mqcth3zF+mcxMAMxvj4O5Z64Z3IaBietKbtceK7bnWH2Q
	3uGVJdpxOGoMqruHxQECtWD41G+7IUm1RIa9YspQMZImX5seizIokZjY1lrq3v5Pw/vBRjVU+J4
	ykA7MH3eoLXgYYNRDNCHIEt8sOH4CIVmz/RyK6Qst6bbVaf/vo9LUMyq8009EqLhK8qNxb/CyKt
	l48IiNkwTeIScnDPfzrDRz88A9ebZuLJKggBdSctaeYY36yIhNSR+vZjQ7OOz+nOIdTzpik8KEe
	uFo6+5jcQtGn21VKxF1zWQpn4W5qZlUD9wHTBAW2LvQtXHkAPrjWDeVECKd3Ph8kMk1FfSneNIy
	ylNPiKNBSLyEUQQj3Q3av+1AUH0u+Bp537GWNL/CJqiOkaVCKxuLNXKpJxR191FEd6feGG9Wn0I
	1jpcmOnmJsB6tyaXNM3SAYXawAHRgEMSp0TrAyy6OTQ7P1m6vb2nHE39OakJH7YjGEYmXwvf77o
	HjQb+dXIuPLk8k4IgaAOEMwIn17hWS++qzFdNTUzUhQAuYMFr1Nez4IZ6g41HtsU2dN2tz1ciaB
	n6kfM1I3+Mn14pRbvXNKPfPMMDS4BczX1oDsM9/9hnlyzDFP3Li5p8His2osgsM87YqLmGrzjB3
	vlFlcW9IeefLIENdh/fhmWsEZNVEBDvndxqsp3lwmyzxI645bvqAJfA7T0QEuomJv9wgNxKaX9H
	FhiIPozoW9PAoNZ8U5jYfHeRTOZRpGcDmcEBp41ERxg5GZumeMsgwA+0Go8B3clYkUrgBYkZPsv
	clfDACQ5IF7Pwrd4+l19TSYqqztue8ec+Ll1AwWWUWX0hjc4+L8/4OO/rKAnxGtxhzVEFQYJjJ+
	w
X-Received: by 2002:a05:6402:1ece:b0:6d0:b84e:2dd2 with SMTP id 4fb4d7f45d1cf-6d2fff908a4mr8571381a12.33.1798315592732;
        Sat, 26 Dec 2026 12:06:32 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2f20eaff2sm4584347a12.31.2026.12.26.12.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:06:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, quic_msinada@quicinc.com, sven@narfation.org, quic_murugana@quicinc.com, slakkavalli@datto.com, karthikeyan.periyasamy@oss.qualcomm.com, quic_rgnanase@quicinc.com, kvalo@kernel.org, quic_mpubbise@quicinc.com, quic_pradeepc@quicinc.com, quic_jouni@quicinc.com, quic_vnaralas@quicinc.com, quic_rdevanat@quicinc.com, quic_sidhanta@quicinc.com, vasanthakumar.thiagarajan@oss.qualcomm.com, sriram.ramachandran@oss.qualcomm.com, baochen.qiang@oss.qualcomm.com, gsustek@gmail.com, john@phrozen.org
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
In-Reply-To: <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
References: <cover.1798028779.git.julius@bairaktaris.de> <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:06:23 +0100
Message-ID: <20261224-00-lachlan-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_120635_147110_4A77D34D 
X-CRM114-Status: UNSURE (   9.64  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lachlan,

> You currently have 264 pending patches on patchwork, and 150 have been
> sent in the last ~2 days. [...] I would suggest slowing down, nobody can
> review at the rate you are posting and you are spamming the list
> daily at this point.

Some background on where they come from: I maintain an OpenWrt fork,
ppe-nss [1], for Qualcomm IPQ807x routers. The fixes and improvements
that come out of that work I send upstream instead of keeping them in
the fork.

The new series of the last two days came out of adding AP_VLAN support
to ath11k:

- the feature itself: "wifi: ath11k: support AP_VLAN, and encapsulation
offload beyond it" and "wifi: mac80211: hardware group keys for AP_VLAN
interfaces"
- bugs I found while working on it: "RX fixes, part 2", "HTT statistics
fixes", "monitor mode fixes and filter flags", "capability fixes",
"channel switch, radar and cooling device fixes", "keep settings over a
firmware restart" and "wifi: cfg80211: fix the per-TID rate and a
background CAC race"

Most of the others are new versions of series that were already on the
list. Answering Sashiko accounts for a lot of that traffic.

To shorten the queue I am withdrawing about 80 of the pending patches
today.

I know that this is a lot to review, and nobody needs to look at it over
the holidays.

[1] https://github.com/JuliusBairaktaris/openwrt-ppe-nss

Julius

