Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA978606A320
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oHLWsCGX;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CDeEWVYO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=; b=oHLWsCGXt5Y59J
	3LVItXqcvQCU5S2kcrkmKSpFe+TwnGe7q74utLt/9KUJalGKD2ctcsvxcSbj/+zE3UrSpTOrzJS3Y
	xBezbW6EhZnJjuglf8uDQHwF6aflaMMNvXqyjrZx15LZxnLR6lgWYhedwJ5nxsjanu59X2h24E3Iq
	T1WLPEErjPbSueX0is5AvPcmBZnGtCId0V4JCrBOkngDv8ury8/baWDFgj2UsAFh9VErIAX0USvPo
	jx3lNdBQWsnQ+C96XHPX3fD3ha/nUeQYkMtGiCVFZX8zPsJLz05RArXVElFkqbr4gS92zNFu0K9E0
	evnfjXr+ljUgvFT8ojrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYds-00000000CXC-1qEp;
	Sat, 26 Dec 2026 20:45:28 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYdq-00000000CWb-1JHg
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:45:27 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5690bc00e9so721639166b.3
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317924; x=1798922724; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
        b=CDeEWVYO9rx0MwWkCaCQguPtBmNyUgr6SjDChsCZ+5bGQQE0jzZUTc6VdTwg5KUJCv
         Ahvr9zoK0ufRfyt93+Qzhx9Z2Y5j87XBeDHb3iRBuLS4X6Ujeuz34UIJ94RNJxwUk28k
         VLha96So4RUt9JTdJXhXXra/9smx+NhvmONcscxvn9xJh4KfS4haTFhzNphp1RVgu9tC
         Eq+A4VPR8aHFMz6juqgORbypmCjX9BpJ85JsiaW2E+PPt9ZTDIojuuvnVnSwZH0bxVGw
         phsdjRoo1Iz+Pk8u30HIWDKYdkVdaaf3dXI/EIhBjwy51rLnt8j+HdH20cJb5LMh2k4w
         a2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317924; x=1798922724;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
        b=izL8kMBSwGaT7K1TYH9SbKlBXWi1GkqThcd7Fe1cEm+3vNp1PCWsSLDKMMh5NmzrEa
         3xlv8GoahmZrXQgvV/LuYJHXHi3NumT0Vv+Bxn6MpTrZX7Oz0/uKubyaFmC4q0RPAe33
         hqzOO4qqA9DfU871KUxNCvd3J9eDa1gEcR/pXEsmtBtHS9ekWAyPXtSySEOTu7nEtHti
         rOIRqRnKgxUr8vum/4xonHdma2tOuK017BMMuev3wk1EgXdcKt7LtIxWbFJngIT3sE1e
         Dk+dCiqNIlbXyaPtW/wOb4vy5B3Wta4nYGhZZ5I1RkYEgrnjqkg85SCv4seRZs4WaM2e
         pzxw==
X-Gm-Message-State: AB4q+uF8nTbrI6Ax1ghrKmHk/AKGHAzrp5l2zpp+MUbXIh1PPcH6AU+i
	s9VV8qWUv6ObOBs7LZ4n6KYXtnWrpT6MWhZiHzJGDRTfF1X5tKw2bwf4GabaJ6DNmY4eZCSKtXb
	+opM=
X-Gm-Gg: AZFdTZePIkCLGOtJpuHFA0F2dgInzY87rWqoxXMN81RKSSGY0w9D7L3HyQFf+RMWKhv
	j8TO3QRK64XlNMQNxcGvU55CPA+tYqkoXuNeQka4czLB4Hw1Nu8rPmOa4pa3m8c2CUcLI+nW5KK
	Cy+jBGqJ5L43oQ9E4S1crZ8T0/LnxnG4ztyxSmBycsPpOgKVXUEP2O3Ptu1eQShxBnPLIMtvcex
	qHwjyldTxM0ScnKoXxOIkaZB6HLs9OMuartBkgbW5A9ujsCOqU0Can+1a+zSfhLK5nH2B45n8db
	Px4z9hvjgM7K3icroL+bFKGGOVZ+h1kdghHitUDxvNqjSIEra20TY1I1jQakTfDaKbjxWTojOHT
	+7Nl3XoAbLxqSEwfDrRuQBsZQT5UZ5/tZHAA+yqravLbELpIvsdZJ5ZJVYeNXzdn1m0GJDIQYH9
	0QYy/foJz+4yj+WlZC+aSFrpINb5+G3nzdKaNkB7c3EWhj233ctGfpS/d3OP9id8fge9HG3H4O/
	qMe/0hF+Fc6IRMsdo1hDmaoAdMHrSGZIFrFkWkHy8pGzCH91n+GXGlmroUQlO+hSyUcmH/5WQzu
	BjEIbIbCc7Mynr0RA40rnKHdWs8ZpQQeIgV7deRDyrkNMEJhGjg8TTRs+KGq9rggFLche5P2Jlt
	34iW4bhz6HV7461l6Hakaqm/lyM1EjVSMUEzeQONshxiGx41sCo9zwuKV6u5pint/3M0cUNtBBy
	ezjpzD5ZWpsVP3vk4rQ2l79jTZ62g8MNcCr9bonIzpRTB80PZ763CB9351rWklXc5TDmsP1+uwz
	tzFXUWynalNcBYsIae3GxcIxgYZS3RRa+ooS+QGE9QBRSp/SUpCC3UY3AgY5c8H6YodYcJDMlpi
	sLHMqcm7w4SSVYFItTjM1XHNE8QBk186IEmNuB5hHuAwyhmpuw1aJ7rvCHfue1uwCHIk0uLcA9Q
	=
X-Received: by 2002:a17:907:608d:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c59ea80eb73mr957747466b.29.1798317924304;
        Sat, 26 Dec 2026 12:45:24 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm612306466b.80.2026.12.26.12.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:45:23 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:45:22 +0100
Message-ID: <20261224-11-1248681-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_124526_385554_D0EB4527 
X-CRM114-Status: UNSURE (   5.29  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 06:59:41 +0100, Julius Bairaktaris wrote:
> Reset and teardown fixes for ath11k, mostly for PCI devices and [...]

I withdraw v2. I am rebuilding the series on the order that ath12k uses
for reset and teardown.

Julius

