Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B406A606A320
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=THXyovF8;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=h7B04WB9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IqOHsRqyNkVsFr9bLxZLxqpEPlUggMJyV1gtvf3RLxM=; b=THXyovF8uXeO6x
	c9bi4L/Pg2lRGW3ScMvxq6E0jV/7Cx0R8FQCRnrxCy3Dz3oCrEMOudaZRzGrDtot0eViALkkNa8gr
	BeE//E7LO0hzH3aT7DnCIHpdbm77kEfta94c8jq/biaczVL437kPUWL4s7Xc+tRP1zFp0pykdWPVL
	bRQfLaJdbKI25tppGa8Oe8aEt1O1kFHXI9aCUvgEeOvkgTokioO7qyurrTYrHGtWG+FOSwBJ8KL4m
	ZfSRPzhscP4/onxxXhkL/h7DJjQOhFeiuSZftiR3eELWVtCfIEpwnELg/CdWBznqdNEnfLum7ocxG
	BjKBfFDaVAFP/s0XcdzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYRQ-00000000Ba7-0yXV;
	Sat, 26 Dec 2026 20:32:36 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYRN-00000000BZd-101j
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:32:34 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c56bf0629c1so735984466b.1
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317151; x=1798921951; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqOHsRqyNkVsFr9bLxZLxqpEPlUggMJyV1gtvf3RLxM=;
        b=h7B04WB9IFEtHKfv2DwpbDgHuwsw2VbXRHItB1W/620E3YGWU2ReOdoSJtFT2ULPKp
         6qr5SItxNERDu0VK/YPuuxTl4k5Mp6Gc9+HTpeTlLLPyK16txWWbzVAv5Omhuu0ubCJS
         R1VtU76/XaQJPIxxwJQP9UYdcmbuA83Obj2hR2P+2Sv/r+nck7nVEX362CMwCcQBGZuJ
         MjhDe1Xm+IU+iHapHbIB+NSrXlkxdSbEAJisXfydqPQxX8x6FdVS8DYM832LH/Bsepmg
         QXVEW39y8Xpj0J8XOQlCgmn/vFSagQX9ZVUUHMRJMN302SZjY+KlgZf13YDZsGSeQs6D
         X9pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317151; x=1798921951;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqOHsRqyNkVsFr9bLxZLxqpEPlUggMJyV1gtvf3RLxM=;
        b=fRmYroB/joS1KPXbufskrU9iAL99pwsbmW9l7IJY4v6Y+sXgzrdTT8fUViZXobQEAv
         DSyE/liLxVc4eG3DG9bbyq12yI50EcwiIz9HVR+9ZxsDDDru2FQUb5lKGsY0E526hfNW
         cy6dhXD3kH1+gHoXJFS94U39cSGicB7iOxLleJ4oh9PDaFSaF8sWkHbVCZ6YE0M8N4/Q
         40bh0JyzS9/dpSJiduUBMTjL6s2Jg9W/IDrht7EtV2EhWWHI1AkkpwtXeMYNeu6VZhNw
         XVTCSPeEyTp/4hbZlUWkbuMLGL+iaUpoxuFQYEWPMqaeYHRd/qxktHoznCfoZO+hEMa0
         wIsQ==
X-Gm-Message-State: AB4q+uE7JONUHSYQfIouhJZRYlilC19rNWafamnsZ8ilRL6xC0PtFEwJ
	sdhMh/MKKj8sePlNfRRZjV0P5wG99U6ORBEIu6Ugauw2PZ0x2n5YlCnWRy+nZVkrmg==
X-Gm-Gg: AZFdTZcOZ0PHXZLgAlrhXgGe1G2BhP2oxlFWQM/9yJ50mO7SQdVV09XLhYaLfzK3uGv
	twt3muP9vm9qw+DaNggl1Krzp25VSHk3vw72vqeDOy2JfHOD6dBZwKO6QHQgP4PE68n0yedxR9M
	1tyxWyA8lBNTTIgG43VINhXhkgJ6Cw2tzJx3kfXqWIwTr7a0t3ez9G+ZXRKAfABD1HV3bRjutkp
	kU11YM9X8SxnEZ0msXLjIShwelhejtlL35n4Pl1bkrgAO/P3yw54Wq0xpG1TnyXMoC3HKKdAIxS
	i0anVRf5aY7DlBVAYncnvTx7x6pKfNjmHvqEEJsO/SJ04GCt5OWaizFdH7kGiCa5rcgc7tfb2FK
	hTLo2+YZRfm2kxQJNz161ipQ1/SO24iRB0TWaj73+X6Qx7N/LjaZ35ZjkudOBws9nUACEbR03wR
	mc45FOZyO+mEbr1DDjdEy+jqpBFd2CaxdC4Z5kI6XgWqzbqF+m9prxt2sczjL7dwVSh7eT6AkhI
	UUPi0UUjdmDNKYGRAWmOiFfgtSZMcZ9Nxwl2sZOaH1owFBcBqWtVCp2G6WSX8BjztSBjbuyFQDn
	z8cJLKgar+v2U+9SgTRP7TbQ3AyRDGRRWbRXK5zHD1g14FqpZQewVyWd4+0BQGbUGE+pe6pfFjo
	CBG7/QKGItKyUaUlcxPhZ4c5Sp7gj2C7e0vQZqHteaOyfKwZE0Bq3ulISKvhNldCnlMhjQEe7hr
	cS0aSMNkLc4QmgLiDtxI3KbODXxAHt0Gi8fHAeDdJ1OWpjVJReW7zdHa8vGVNGJO6OOJOnNKpqw
	PNZKTkYPxSotCcQ1DkYnV/Y/E9Rr6xm/3X+9sHIwXpPgUrGJZEqGgqiCUxuiCQQhvuBpbYwneYz
	jRPukT8ar5mtbSt9zbd24p5z5IzBeS32BQkbjNOSX42ldmWdgO6ZcEagXVEGKLdruB0r9ewc9YE
	=
X-Received: by 2002:a17:907:ea6:b0:c59:b492:fe78 with SMTP id a640c23a62f3a-c59ea7f8778mr945230166b.13.1798317151072;
        Sat, 26 Dec 2026 12:32:31 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e45sm626834166b.4.2026.12.26.12.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:32:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v3 0/2] wifi: ath11k: do not fail down transitions of the station state
In-Reply-To: <20261122150811.3135445-1-julius@bairaktaris.de>
References: <20261122150811.3135445-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:32:30 +0100
Message-ID: <20261224-06-1218684-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_123233_408696_6CCF7D4F 
X-CRM114-Status: UNSURE (   4.66  )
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

On Sun, 22 Nov 2026 16:08:09 +0100, Julius Bairaktaris wrote:
> mac80211 warns when a driver fails a down transition of the station [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius

