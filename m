Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E7E606A684
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 18:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sXALg1N+;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pkOu7UXZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=; b=sXALg1N+lh4iX2
	FfZUnrXjIN72eo2mBxgAoSM5e4KdTtwrCsgUEJ3jl2rgduQuwThrAMnZSE2tFzCaJvNWQH9QDJgYI
	Ou1XNegBOu0j9MIU1MVI9/gvO0puRPS1UfNAMG1pAcTuEr78fJEaITFjKvwz/N9nS9TtM8KHjVX4X
	bv4OgAbpOqMpoj9z8LIx7M+ZRf+veHIRLs0Us3jCHolgOBDVgKqzGrtAVZYLt1neTt0Nq7RyOxbo8
	oCJ+NwboPATkbmdWPD14Q28Xu/I9sO9Kj6A/nbW4YLqoGcoWMFJE98DJ3dgfhpBXyA/TC3SMbZ07o
	lQ2m9A0mjjj0j1m4j+mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFOR-00000002i3c-1Hd8;
	Mon, 28 Dec 2026 18:24:23 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFOO-00000002i2q-2xJU
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 18:24:22 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so2515247a12.0
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 10:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798482259; x=1799087059; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
        b=pkOu7UXZX+Q02UblovbkVGnbD+SEvYd8nbRO6rlh9Wi4Xbi+JxQoOiEMl2n+/FPRGK
         gklTl8EaK1GKnPW4lDmQGTLhwvr/GQAyi8ExDm0RqHWmVRd/dv6xmW/SktiWtFXFJzKj
         Z8NNJWNZVpU2CO1g/1rz68XdgZgb2auWGc7YSmzARTZAor7Tget/r59jv1107wX9o8VV
         NJpAhsmBlqjbs7hxYT1u6urQG1VwFXgzsMNK3LzY8CbzAO0mZH/s1IKwXDwYsTWwvdA5
         3D2qMXkNkUEQDcftDEX5l1k+tIt0q23mF//KacbeGL0hbtBlTV6BZWjOtmdX15+TcfnV
         gopw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482259; x=1799087059;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FSWK3m2FT0cUtRZ0XvwkoNSaQgcWCNc3R88xnIDz0JE=;
        b=P0MDPvlXxHyDwGPDSo5y+JnMxHW8evtnF2ChSTSw+ecw/BOu11nOzk200Q6XpfePOi
         rOx/7ShPY6G43Xwk54+sbqF/pp50Kzm5OginOvhrxjyZpqr7eNcy6nCUMNnO4TZETbSD
         jIHFD7XfG+Iq7XdGTxbhWr11i8jGxHilcv0UvzbkGYdKSflRTUnLwDnl7Zn4ntU1gdB+
         SCGxvZZDiZVmKQuXEaNw4No+A+BNq8I22+Fhzf14Pa5j1rm87nNILPlL1lCi4cHR8nyF
         nandZyJ7aN+kBjxAAEUzVO25UtT9AcUPPlp4SMcI/ebGsl8LVwJK9uTBYO4pe8aj5iKg
         jdlA==
X-Forwarded-Encrypted: i=1; AL+hErHlpDBpA+IhsU/8CwfLzEd97fPW0YblPm7F9HB0V4VIywpUuxFKFIammDvZijy33oaAoQu95y0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGssOolH6ov06Bi0hmPBXlCVob5vBtu8WQe0TlTva6hgmF3iTpi
	Bb72XtEkzJak0ACpG66pGjRH74XeJxQ0DTON4PzZQ8fdbzY6HOpOs91OfmxX0Wja3w==
X-Gm-Gg: AZFdTZctPqvr2niyyPBYWuIyJNmOGkOCvoNpkAAjhZcrh7UOHWsAEC6Debbo6LrLFdM
	cDEfPKJMrwf2p3bXfEFYKtOr/QODnf9UlLLIKZlANcBP0OccHKQ18ZmoC8eAxLsRaodtY7WCxqn
	nBAWL38DaFi+ZXpyi9FlklUju68e6lN5urrxTTDfYNjy5CdVImk7+3zgmIdLfX45BDHIoe1btoO
	U2z/IcppbgxS8rCFRZk4sMkT3kScCx5tOmw0PAaqk+Vu/x3mBWnhjSh2lJxXK21SneJ3OWmE2W6
	a0VNGaJ5OHBXINPFGORK4bqF+RUoTEwKW2gpf3rTruCzd1BL2aPpo3X7V51+bxQ8gJSXFa9KSun
	+veDKKEOY8daSput0mbI9Dny/5pkaTGzzydurI6iOAsqyfTSBzdTcXTl5q9kMClJ/ITV8VXn09P
	P+6UeVlTQm51S0Hnib2yANPSMLoir7YTwLY1DwS+h2QUM1/CUUtzlnr0W2+RtLAZpugS06tTlcc
	fy8sr9lfxLgqFKWKzCur+nCYX3xvA6RjGKw1m1Weqt6qXDdffF2be683yer7c/EkifVV7DD86An
	jKw2fOETKOIVKXKmc+uF5WRBT/t9BIUopyOiXfcsEwmi8YUGF1KwBUQCbacKeTWjgpNivptsy1o
	aZ42raZD7f5dxKlKeDV+WyDrYopAEbF13NYJfJyDC1OiXeAFU+0UjyCiHDc4OJchKGGVJp/sEp1
	PplXXkPPdC3d7dvsRdzQ3o+d7X+FBCp8eFZiG5AJFhIqfuPHiyjIS1FmCev87Nxs0BOTblSBZlp
	eGudDEauPZe+Wb0Ahb5wwvqzZE3xPyEtVVQmYVlaFp0vZ8hRXzx69BHLjmQi7fhWnFmYpxL3Rqm
	vuwF+inLMnhewGa29y03mJfoMChFsIuec3209HAfMcItzdTnRbuYzy0BXM+Z3w==
X-Received: by 2002:a05:6402:2423:b0:6d2:8b03:9c60 with SMTP id 4fb4d7f45d1cf-6d2ff9c76c7mr10436197a12.17.1798482258605;
        Mon, 28 Dec 2026 10:24:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3cc504376sm5433344a12.3.2026.12.28.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:24:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	aaradhana.sahu@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	tamizh.raja@oss.qualcomm.com,
	kvalo@kernel.org,
	john@phrozen.org,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_vnaralas@quicinc.com,
	quic_msinada@quicinc.com,
	quic_ssreeela@quicinc.com,
	quic_bselvara@quicinc.com,
	quic_jouni@quicinc.com,
	quic_rgnanase@quicinc.com,
	quic_cjhuang@quicinc.com,
	quic_mkenna@quicinc.com,
	quic_murugana@quicinc.com,
	vitor.soares@toradex.com,
	aishwarya.r@oss.qualcomm.com,
	reshma.rajkumar@oss.qualcomm.com,
	ooonea@gmail.com
Subject: Re: [PATCH ath-next v2 00/14] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Mon, 28 Dec 2026 19:24:16 +0100
Message-ID: <20261228182416.247483-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_102420_773693_291F8B69 
X-CRM114-Status: UNSURE (   5.66  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Julius Bairaktaris wrote:
>   wifi: ath11k: send the queued management frames of a removed interface
>   wifi: ath12k: send the queued management frames of a removed interface

Please do not apply 13/14 and 14/14. The others do not depend on them.

In 14/14, wiphy_work_flush() first runs the works queued earlier. If one
of them is ath12k_scan_vdev_clean_work() for the link that is being
removed, it frees the link, and ath12k_mac_remove_link_interface() goes
on with it.

In 13/14, flush_work() can wait behind reset_work on workqueue_aux with
the RTNL held. reset_work waits for a restart that needs the RTNL, so the
removal hangs until that wait times out after 20 seconds.

Julius

