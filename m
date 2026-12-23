Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A225606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 17:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IsjC9i1+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4OcaqN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=; b=IsjC9i1+Ki9An5AmJRIdeYVGRX
	zmUm3pcKq7ZHgynbuAYySHmuiJuvlGA34sQR2JvcqJFQrlQzUE5OIVGYKV4mUlyFXGDSI3M8o6Bhk
	IdQLygioUZG2kLSiT1dACvwkQh7GdmlLhbdN5Bd+HwGS6rsT5qxc811vQXnaka42ekBkgbkqyVStR
	2Gz54HDM3uiR1lmzncU1QVoMjn5UX85a/KGXgioE5p+vENIOI5rbh+r3i70SEvFfI4QSRaFVn9HQe
	iHgntItTLDNaS7NqUiv2froQClJkfZ+d2R8NweL2f8G6zR18cl7qDMwDVSteJXg577t3a8MqdqoxK
	RWxImhcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ4B-0000000Du28-3LQ1;
	Wed, 23 Dec 2026 17:23:55 +0000
Received: from mail-vs1-xe2a.google.com ([2607:f8b0:4864:20::e2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQ48-0000000Du1g-39xm
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 17:23:54 +0000
Received: by mail-vs1-xe2a.google.com with SMTP id ada2fe7eead31-7db2122e74dso1019793137.1
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 09:23:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798046631; cv=none;
        d=google.com; s=arc-20260327;
        b=gAkbvQY937ZkO10/l0Ygzse0r3gWfXLzLI43v/ilekHrAALbBLke2QaUZWQuABk0aI
         aCCsyhtaTLUcg4CHHmYv82H4nIYUFCCrdIR5zv/E+bPh1vRsmReC8pzoiurWYtHkBywV
         bR4DY8gW//QqZzjdkqIuS5Vq7Y+xjJJae2xvhOEkz9He6newl6rYEkpW8G8j0u6S6oCp
         pGKotHRPBjdOMXZNBClvS9dIxrc6gX5EFkd4OCyXaxPAnNSQKL2GW750RXuSuBYyiMVW
         NNOzphjSVanprgqSaR/SKxQRVS4ONqLla582bRm1vkRhM6AwAxYDm1rpA5WZwHzLmNCz
         GzQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
        fh=SgDwtRp3MHz3HbFNUjFyUxv4CCbX5jIMZY1Xkxrp+Ls=;
        b=YDCmkRyzmWke4wQzhLtlpOKDW4kEDKe9nW337yygLwFyPX9zYEyeDn7K9Uirf6hjEw
         yLMUV3sLMklt1pCWwJyK1wnk0U2Ok1dH5JqRjPYBR2QQQcm3YSOz7Fvz6iOCJ4cKVhUS
         vNttx21Oz02TKXu58yMRxOf4hNn0dAXbrEWj2PGA6ODd7nvj73HzI11epXkiL5eMHqVQ
         8x4hVXPsIxyGiosi1vpXechNvutM6rJwiiGuCio4loqYkc3pxFQHe5aUV1c4SDj/lyGN
         dQW1lKXzngWNw2d5SZ8AeA4M6a1kw5p711KB8Hg9rt3kT7K/HFpg9SVhNIPBbTGqwPRW
         9tBw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046631; x=1798651431; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
        b=X4OcaqN77MxVWcTIKNk930pq1r7tzwckPuHXyxz6PlwJbQFeRhihpBgeCghY0R4p4I
         +y/0yzs2drTBt5ww5FkahLCnx0NC5oQ8APuzkuAUx7aY7l4RGrcCA7P309AhYDye/W8F
         /g6kJHOmXWlqFQp6A7TBt2zYtDrQbVK7CxNRvQ8QmoHjubUN//K76e9Dn2VN1S1/42b+
         Jh6FEjJJV7LkpqgxCohwfyLu2b6RRANAVVGljOji7MrLvAgxdafdf1S3mkJjBhsDGDev
         kloEva3Xz8SVu9yaNEzKM1r1lWPIqNxAgTYAtGCkT5cdHII40L03nhnTFlh2F7J7spzZ
         t2BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046631; x=1798651431;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XtSsd5S3mZyJfwbKAYyHxHrcLYefyZdeGekCi2RfBHc=;
        b=u5e2HtUmubl9cxh2LEsS0Sx+8XhdGBTx3L5foExH0gLQyGouUBFcUXp8yv+Y3h4TXw
         +SSOMBzy5CNp+u6O4TVT8xMwQZYD/OZ/qNdM8t7hbfPgpB8GNNJcg69d92Lj/THuUHfi
         Cb2HTNpWNCb39mPIVIU5hzDVGNtc18rcvhtM1fgv+D4tf846LOZ8uNCiTn21G01BzTaP
         aSvznz9nZw5e8ScLesfgG6mWMyDRtWFPFBE91ridFy4QJCul6aJDaSX1aiSsESchtFnN
         031fdw6LHc4G3Z8+4D2kTT5FjPuP25kmHUgh5DakGnNESM3SFXu7U9d1r13nDQebHkuv
         3Kkw==
X-Forwarded-Encrypted: i=1; AL+hErGZZ3Bp0eIvODe8TQeWyyCg2RDqnSxxDbKXOC8mdlUc/5xfk57rtBoUGytu6mGoXkORHjDAoFs=@lists.infradead.org
X-Gm-Message-State: AB4q+uGad9ZV+BoD96NmB+UraEe6yivxiWj15GMtLBELc6eNaIatobqN
	tyBJg1XhpAqWqe6hN8Pw5aPe/KtM7JgCpO+QX1BzXWxqVyrHLEamI+UIH5l4fVsjQ5i3a+IgDMf
	ss6bp2+4v/8q4VtVrBdfZ4/rUXC3yoUQ=
X-Gm-Gg: AZFdTZcQ1Twk9get83yIt/YH8AxKEWO2VIAoxaq0UqJWrWL6tbUTbe6k+sXaOFYbHrh
	2y/pmOVkZSbOevOeqoqkC1ODVmFpoPMOE2KGwTdXmiqIZGaeTW+CniCb7Lse77USwgBoalqT1/5
	V3AEBh3WW3uME7d9EA1n0rq3M4ncOSWi1UNLrDHr5wZOWO7Jk4WKo4YFuuMk5fxRZNRr18KM95Y
	AzezyiJBSDozsuCuGzG50sSzXa0oisNsYMXhEI5RD3sm2A5gA2zUNyExbnWoDCCRcw6ddvdKnW9
	zQkqkAEXQSFCFdMiX5ilDIMcuHulRaM9K9xCZAmUHFGr2L9689VNTGGMUKmdyrrBfOQx2rpbax8
	2Dthu5N2CK6ORLbyfh3KWP/BxF3r2gCLAJEKjj2XT0GvMe6KGFtfVWc2W7TcXUZLFlTFOiATK2G
	I7IHqaMl8uOB8hdYUaWdg1BGvmqkBgZs7bVzTuSTY=
X-Received: by 2002:a05:6102:3e84:b0:7db:b79a:47db with SMTP id
 ada2fe7eead31-7ddbffe5f67mr2652899137.10.1798046631081; Wed, 23 Dec 2026
 09:23:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222201106.1923711-1-julius@bairaktaris.de>
In-Reply-To: <20261222201106.1923711-1-julius@bairaktaris.de>
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Wed, 23 Dec 2026 11:23:39 -0600
X-Gm-Features: Aa3M54pdSjXxbRgZgPq_f6YUvBl9QRvaalNcHAjU9S4Vsus0bvMUu6ngBU3iOaQ
Message-ID: <CAKobHXD0bAM_Wt9-YH05_P=QAzsD2KNWP9zrimkm2M7HWZ6ZLA@mail.gmail.com>
Subject: Re: [PATCH ath-next v2] wifi: ath11k: report TX retries in station statistics
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath11k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>, 
	Tamizh Raja <tamizh.raja@oss.qualcomm.com>, Nicolas Escande <nico.escande@gmail.com>, 
	John Crispin <john@phrozen.org>, Kalle Valo <kvalo@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_092352_805872_BB0ED66C 
X-CRM114-Status: GOOD (  10.29  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julius,

I tested v2 on an Arista C-360 AP: IPQ8074 (AHB) on 5 GHz and
QCN9074 (PCI) on 6 GHz, OpenWrt main with backports 7.2. One 2x2 HE
station (WCN7850) downloaded for 12 s per run, and I compared the
change in iw's "tx retries" with the pdev mpdu_requeued counter.
That driver carries other ath11k patches too, so I placed the core.h
and mac.c hunks by hand; the dp_rx.c hunk is as you posted it.

On the QCN9074 (160 MHz, about 1.3 Gbit/s) they agree in all six
runs: 22001 to 29649 retries, never more than 58 apart.

On the IPQ8074 (40 MHz) v2 counts too many under a full TCP load:

run | tx retries | mpdu_requeued
TCP, 4 streams | 3379 | 2262
TCP, 4 streams | 3353 | 2250
TCP, 1 stream | 2675 | 2080
UDP, 300 Mbit/s | 899 | 887

Five more TCP runs were 28% to 79% too high, and UDP at 100 Mbit/s
showed 197 against 184.

In the four runs of the table I also summed the TLVs. The completion
TLV's mpdu_success adds up to less than the MPDU count in the ack_ba
TLV (HTT_PPDU_STATS_ACK_BA_INFO_NUM_MPDU), and the difference is the
excess, exactly in three runs and within 10 in the first. On the
QCN9074 the two sums were equal. I don't know why the IPQ8074 firmware
reports them differently; maybe someone at Qualcomm can say.

Taking the larger of the two fixes it here:

acked = usr_stats->cmpltn_cmn.mpdu_success;
if (usr_stats->tlv_flags &
    BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_ACK_BA_STATUS))
        acked = max_t(u16, acked,
                      FIELD_GET(HTT_PPDU_STATS_ACK_BA_INFO_NUM_MPDU_M,
                                usr_stats->ack_ba.info));
if (usr_stats->cmpltn_cmn.mpdu_tried > acked)
        arsta->tx_retries += usr_stats->cmpltn_cmn.mpdu_tried -
                             acked;

With that, on the same radios (the v2 column is v2's sum for the same
traffic):

run | tx retries | mpdu_requeued | v2
IPQ8074, TCP, 4 streams | 1839 | 1839 | 2928
IPQ8074, TCP, 1 stream | 1908 | 1908 | 2504
IPQ8074, UDP, 300 Mbit/s | 972 | 972 | 992
QCN9074, TCP, 4 streams | 28598 | 28596 | 28566

(I ran it without the final "if". No PPDU had more MPDUs acked than
tried, so the "if" doesn't change these numbers.)

There were no warnings or firmware crashes in any run. With that
change folded in:

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1
Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.5.r4-00683 (AP vendor's build)

Tested-by: Christopher Griffin <christophergriffin05@gmail.com>

Jeff, please drop my patch for the same thing,
https://lore.kernel.org/r/20261101-b62-tx-retries-v1-1-c00d4e6e2739@gmail.com
I sent it without having found Julius's. It counts the transmissions
of each MSDU, so an A-MSDU counts several times: in the last QCN9074
run above it would have shown 184403 retries.

The tests and this report were done with Claude, an AI coding
assistant.

Christopher

