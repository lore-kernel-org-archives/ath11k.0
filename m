Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A852606A320
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LKH/B4Xn;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PPt7Z7w+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=; b=LKH/B4XnXi1AI9
	y++WZsZatwj/jsX43tUcr2cjnnlLaV6MbzsRAnjpu4TlD/rgxZFSpqJ53UhcwHArJZUFvRx8lVNgd
	5qxytnAjy8Gz8j+Ls6I5UHhVpS2VdquAJ7Oy+DC3bT0R+Zc+5dIqvv/OmqNknjI6yjMouPRPUVfGH
	cbIxzMnfDmh4LJ34PWfTxv5/i86OJAPwlPjJKq6iP1yWLyAK9xD2CYRs3DmMnDXDSWQ2fBKpU1pq7
	KsgaBrqzl6m9M5xHrVqviucN2YL5b+/ah5sNcBKRkZBM93lFAY28IBWCRIHxOtfLmryYCnIGFW4gm
	lhLlyfKaGnQorYXFPU5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYIP-00000000Ad1-2eIZ;
	Sat, 26 Dec 2026 20:23:17 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYIM-00000000Ac9-3qeB
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:23:16 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c566b9e2899so679192566b.0
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316593; x=1798921393; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
        b=PPt7Z7w+hxk/vkNUn/ZFpdjSWq9AtrHVPEaupDjwYcsP7cKl6EncPm5XIO7XiuTO8Q
         KrYUGmEnVstlGmm1EVF947LWwOTka9J4acBomcQ7pex9eTAQQI4uzuePI5xfpGtHOJ44
         Cg50kVxSGf/VqpXbUET4ck7S6rgoLoNLE1EWar9a3oUhjiZTmtOtO6vpWy0u0bUo/Rio
         hi257JkZPTg6tfmGsRFRAqFegPd21LRdFsmJchP9bT3OL8GjocTX8+ZqMon+Gn0xuzvb
         LZDUQahiBXp1q9yZREA+BSVTNeJftVUUyXdi5t2baky8i4F6g0wO3EAlLCwEAza8dA5P
         CcEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316593; x=1798921393;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
        b=LC2aAzld/2Jlg4lKDrVkf78hM7Sc5a0/xbvVywGJTm1DgwdfIFt500mVguDair2l9y
         T6Qr3cKelSyGfPn85AsP3XDPiuJGnVOF0hto1IqMyNO/3EJshATWXUa7ATR5ccubea5W
         Au5ykt3iFM84EWcvCzRoqmiprVhdS34wsf0nte7p7KPaVhfQc4zlPOa2D+GOlXttSgAX
         +XPnXQjJcksPmmczhteCmXTFKYLORXbJ3Vpb3VdbIpDQ5w/CopeOfETFMJ+uyl4YxIkR
         NgnxL65EY4ahFUEHXi6Ggf4ANZ7j2D6lumu6VwH9owAkps7xuBS+Te0kf/GI2QEzbg9V
         Bi+Q==
X-Forwarded-Encrypted: i=1; AL+hErFuOK0BWoFun6sD//mHvpo2iXt6lY3oepK4nDWNkrIDDFQOPNb2S1qroMjIq9G1zzriWImKjqo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFiD1xqlzoJwGZjUdThg82Iky/PzmPa+brkcAabPX7pRIqXyKCk
	sKml8KR9Yy747w+j+6r9Y+/qYV+1zNQ9zVFKhg2lPVlMnbcnXgbq9zVhO8ePTd334g==
X-Gm-Gg: AZFdTZeEGpipBu2dzSb2zwncO9Fxjjavu7+bNN09q5YKGngkrHJsrcpIAo6enO+YOiR
	zzjUwUfiES6sNlHZyFiNqBiEHqft2vYGjgvAxFOViRghk1aQdD7T+ntI+Lkp3bdC4M5Y98tq3m0
	99TUVLG3JZbekfwNzkzVaGHt/DbK0boKA16mIwi6Zzx+x7JhUws1oYYOZHfKk9VBlTKpXLTKFVA
	KitKtsl6QWb+7Dy9Eqg3znDUiUWD9M6tc5EK4PPbA73iPHstVpwVUL5jaHUE88u9zEnmnSC1nDm
	NXP74WlWpq3KMs2iIjL0FcTNaDs/o1QBDNfwBBnoBvMeL8HmHFZQYTayC46p8eXIq8AVygtI6Ft
	Bx273Etzj3SycmtkvnzfRYk4p6RnBU6c7znm9/9S26L+esfeaUcb5wZTluluUTvOhnr3a7tzqP3
	i/DjM6yvykMLx08XjUGP6W64GDurduCJjwGEwwXsfcVL/a+Y6eeyOjNBG7L3k0bdVg7a+RjE5y+
	NrBJZCSQxvxAiJb2Lymda8AaryA6Prulyf07UYmDn9/sHHSrOq/MlYH7fM+fnKThkjcGkktChgn
	6J2/smpi5kId7dOeKNlX7gCMd7mt19PWDLThnzlsbucWYdiy/IqJ1iratmXZN/cA442L0quLRdb
	JyTgYTnUsQWFfnq0sh5FKqowrKR7Fo/2oVyNranvHys9ASI7WugHRqx/X4HqCswipF92c215Kb5
	nTTBScQcS3moCsaRbT3dro+/3wp1PDw5DfP+wYvCw9Vn0Wc5ug8htPqQ7cwSSEBY8J8TSNLkkuR
	Tp9Nm+cn5JsP42Rmr9FjQfm1KMZEmCfg4JqzMPDspqmZvEyWTFJW7fNMgnxQNN61NG38P+wmUsM
	wMcApn5pXEEP7KmCuGOnvNsCJl3EggWPev7WNaKqGFIfWdXQot2kSnSRyCwGf/aD4qLARJyto3U
	=
X-Received: by 2002:a17:907:c21:b0:c55:4202:ade0 with SMTP id a640c23a62f3a-c59ea804db0mr929427266b.8.1798316593059;
        Sat, 26 Dec 2026 12:23:13 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm642302566b.7.2026.12.26.12.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:23:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/6] wifi: ath11k, ath12k: capability fixes
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:23:12 +0100
Message-ID: <20261224-03-1252276-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_122315_010034_6066E232 
X-CRM114-Status: UNSURE (   4.09  )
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

On Wed, 23 Dec 2026 13:21:32 +0100, Julius Bairaktaris wrote:
> ath11k and ath12k announce some capabilities wrong: the number of streams [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius

