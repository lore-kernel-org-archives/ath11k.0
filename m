Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA10C606A31F
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 00:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a7bMKnYY;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=W/nLPwzY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FvdimukNYHSxh03IvYj4DZGP+Npu1xDum+AE7tB1/HE=; b=a7bMKnYYQEXqBK
	vMMqnlqUhYowHk7uAtfw4xUFgQuSuDQac/wbFupEV2FYV6v5qrCMoVmMVm1fUI+HvGy+OSAqxuNVQ
	YmI00zjegbEvuyaQ4GI2vTrQ36g7QL8ru52i1l2846dtB0hEwWufIClWpFWOgkBBMVgWE5HmiHBcF
	yAGb+ukkCNr4Eyl8235FfWJHmeChpX+4YG1qq0CLqBUyQQEpcDJkThe3CSZR1BErdJbQugF5o3HoZ
	5oExoi/4MPL+/Pk+icsdl4bweM9SEBaEs0AMI2P9UPL9M5LGOWbMqJMoKfCTYLqD9XcJTccH8e3RD
	LMyJQ91uact1PR2SWiWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0JP-000000033Zg-31lS;
	Sun, 06 Dec 2026 00:41:07 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0JM-000000033Xo-038I
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 00:41:05 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c51373ae637so125108766b.3
        for <ath11k@lists.infradead.org>; Sat, 05 Dec 2026 16:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796517662; x=1797122462; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvdimukNYHSxh03IvYj4DZGP+Npu1xDum+AE7tB1/HE=;
        b=W/nLPwzYXtD41KtNx1siFYmmD65HBTK+kgGUmzI4SPhDhp+b5fR2cGfq8O2qwCz3sG
         Uf3ZsMmM3c4ERDq7TRYamCGjXMZVu96KHtKAweYTNJtwRmATuYAuBQ07OitKxImAq217
         0i6HTS+173ausfvQr8fVOfF9936lHOmVdGlMiWIC7uPZMv4K78tCYz0wQJvaSE6wiJL+
         ysKz40hleRk/b8ohpweTX3SF9grxLUV85sqPPugIx48oVNFliWw0k6P4kDzIN2hStthH
         FSRvJRT2GicofHBq4M4von5UAtpTdtz2C0gluJU09DFoAFT6p1Ukh3yIAJvoUfPnjQnc
         RCdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517662; x=1797122462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvdimukNYHSxh03IvYj4DZGP+Npu1xDum+AE7tB1/HE=;
        b=oukij6qoOXdCm7ZBjjAGKjWKnJHw9SmbVtRfUK+tLve5IezvprUw+IgpsUJ6wMFHqt
         mkf2I2Hle87R61I1itNutc5TigvY05WFK1j4OEhWhyfLL/YypRXQIOraBIKhdtmlHEaj
         /9YEuCp2iSxppvFiyGo+UXqP1/Bk4uvivJaAsUjfbqM/NJUCS8LWPg+Q68oKH/hFLVnL
         wvevCGQLkxzyY4ACuJsv4hn/TEZGpEpXEHUb4Jodf6QeNsKpZ9rn7fSrhBxGAsDdOYHR
         ds2lMUpXAwwpZOAAM57qJwrwHkCo4YYyvTUMNrLoLj9FMtgKSTsoiwjNMsmbl5Gh/zZ1
         C9Ag==
X-Gm-Message-State: AB4q+uHz6MEm+agRX+v2lmpCdc5zTcGPXCmHo8i4OjdfgktFvrK0c76B
	Zc61bp5OXwEGGUg8iv9olH0dEBGN2xICwn+s7GawMkPuTiBXHuAH/JpsNJAtNluxMk/P2LmO45y
	OzGg5405S
X-Gm-Gg: AZFdTZfpMYMfcL3mFzU2xfIkH6GuEDJr67eDjAWk/tJyK2JdEFiN7/4b8mgohpcPt/7
	lIHrzBGrk74ZYL6pVqEOCA5KbN11VW/tJQAlS89e1/1AkwnqBTQ77HLMpKlabKKGKAFZwvhjTpg
	vcKZC0ozb7mE7keOTVhsDJA9DJm/aPT8YOfWdpe05JzTuJATPUzph0ZOszhI3PxX97TLwLanGbs
	eykLC6ka3Xim+ygJoZ1RUnbrY+cjgkj2x8tdKabCZphNv0dDI2o/iy4R5qVmLlLKHtyjH/o8zwf
	H5NL1nUcqnu0XQ+qYvY1Q2GJcJv9yJuaH0Ay04S+pD2YAiGErM4yEalMYDthgG5zqGv8BhuW9he
	ylq2++/0Yt/tmu4ngyHvgIxwC1Pf+wDCf6UQQz9XxbPQY+0A8BkcY3D1yxjpPQrW0BdHcEJDkiP
	hZfnskEpZAn/krJUQGtlfx3dOMcKmGjTQlH9iN+1hyiKQjm888nLT8pmbl4vDa5N+cO9KSQ+wmw
	JJu+CxqCkWpgkRBB5DDnFqyuCC7YIZbY+Ij/kNFYUrdANDullx6XvFrsGWf1z5EReX0HIS7rBfG
	4ZiZf+Kz1gImPHo0mQq62jupGUjPl3HBkw53DW+E8dZSq0YyFRuvGFiDDADcO5LFb2uvqqMjhZI
	+SB+fJRI6Nby2PYBo7vI8tt7nNf0+bG0g1FWrCzFRyQUEoF2UVyEtD5pmlLWVUPPc/Tq9SmI3eD
	ZWLLe6T46GWnLh7QVKM6tTAoeV+OxLrtGP6D+NmXVVZ9ErOs3td0W9RA4XedaT3bYIhOsfkHogB
	bM7ScpvBz/PzvlFGs3YAj+pAL1cK3S4HUtrCZfClEAJPpf3kWENGOZUT07T7xl8S8xJfCmYciTL
	5Ob4Z/At7g==
X-Received: by 2002:a17:906:4789:b0:c51:4ffa:d934 with SMTP id a640c23a62f3a-c5261b3b04bmr377997766b.2.1796517661871;
        Sat, 05 Dec 2026 16:41:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.60.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm290229066b.43.2026.12.05.16.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:41:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	kvalo@kernel.org,
	usama.anjum@arm.com,
	john@phrozen.org,
	sriram.ramachandran@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	rosenp@gmail.com,
	yaojiale02@163.com,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_murugana@quicinc.com,
	quic_msinada@quicinc.com
Subject: Re: [PATCH ath-next v3 00/13] wifi: ath11k: firmware crash recovery fixes
Date: Sun,  6 Dec 2026 01:40:57 +0100
Message-ID: <20261206004057.427994-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121230731.1206043-1-julius@bairaktaris.de>
References: <20261121230731.1206043-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_164104_108617_63EC7D5F 
X-CRM114-Status: UNSURE (   5.10  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 21, 2026, Julius Bairaktaris wrote:
> Firmware crash recovery on IPQ8074 resets a waitqueue under a sleeping
> WMI sender (1/13), frees radios and ring memory still in use when it
> fails (2/13, 3/13), sends on rings it has not rebuilt yet (4/13), and
> lets cfg80211 commands crash the restarting firmware again (5/13).

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius

