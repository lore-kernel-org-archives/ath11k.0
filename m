Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14460606A32F
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 15:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tKWlpXdt;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=CzQG9G4S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x3Mb2E71YdLFBxi5NF061Q1o51rNHV3CI3RtDWRWDZc=; b=tKWlpXdtyU9Ps8
	Ah+2mVg6CI4bmKUGFTqik0MzipTcovnPozNaQWxvCdQTCnTSLJJ9j7KWA9REfxrMa/1nQ5GAIhMDW
	KbdjUoAuVOKi8nVdJ2KOa1IohmlMAyfkZ/urdQI4xBExMBGs5qua5o1i3kHyCvig16OyijHxPHVWa
	JCtJSvYQigVlWIGSdwEbz+4aivZ90WOSBVi3xHW/a2eiiGgYipy7iXrkJ1PEYAgKd0oZQ74e1GJdY
	BIrJwf4C9VTG6QYRd4Cmjikhg6blWanmgLi+yj8GlPeGQ1TP3VAM3/RHCMeeC0L/wTexJs/0A83Cn
	3TKdC1jME0rVZAUh1qLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewDl-000000051Tk-2ypC;
	Sat, 19 Dec 2026 15:19:41 +0000
Received: from mail.toke.dk ([45.145.95.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewDh-000000051Sb-2TdN;
	Sat, 19 Dec 2026 15:19:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1797693570; bh=KsxwJWFWV28rMQRT7cQmYCPKH0jBrNAirvyjexnDw84=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=CzQG9G4SBFXFlxUMrh7KIve9/WDgSR8nlLuCosXtyHQ21QJxQrrRTrozACP1QsqzY
	 DgdOiB8mqexBoy7az9N6rM6eShuExzjLy6K5jurpnROVhi+7LtS0FDBbBsIjj8Uc3G
	 EAbqDK/1qEbKdiMlfXD8v5J8ktbxDeRV5952/NvDDcRcjLXDYWbihzSTrAwyw125k9
	 fLp6l58YQ35n3NOC39Yp27cIWtKglIE5exrkR6sD+bK4gn4xy8EBUyF5xkyZa1zO+N
	 W7qyniekCqPha9QhhlEQ7tOrGqHZKCh8Ao+wkcekxg5szsiqO8JlwzIXL5rtT6s7S9
	 eBi2Q31am+omw==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Benjamin Koerner <bk@simonwunderlich.de>, Felix Fietkau <nbd@nbd.name>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>,
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang
 <sean.wang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jeff
 Johnson <jjohnson@kernel.org>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, se@simonwunderlich.de, Benjamin Koerner
 <bk@simonwunderlich.de>
Subject: Re: [PATCH mt76-next v3 1/2] wifi: make ath spectrum capture format
 reusable
In-Reply-To: <20261217-spectrum-scan-v3-1-b34bea961cd2@simonwunderlich.de>
References: <20261217-spectrum-scan-v3-0-b34bea961cd2@simonwunderlich.de>
 <20261217-spectrum-scan-v3-1-b34bea961cd2@simonwunderlich.de>
Date: Sat, 19 Dec 2026 16:19:29 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87a4m1cn7i.fsf@toke.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_071938_083737_4974EFD1 
X-CRM114-Status: UNSURE (   7.15  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Benjamin Koerner <bk@simonwunderlich.de> writes:

> To be able to reuse the TLV-based spectrum capture format used for the
> spectral scan feature of ath wifi driver family, move definitions to a
> common header file and replace ath-specific naming.
>
> Generated with following coccinelle semantic patch:
>
> 	@@
> 	@@
> 	- struct fft_sample_tlv
> 	+ struct spectrum_capture_tlv
> 	@@
> 	@@
> 	- enum ath_fft_sample_type
> 	+ enum spectrum_capture_type
>
> Moving the enum and struct definitions into their own header file was
> added on top manually.
>
> No functional changes.
>
> Signed-off-by: Benjamin Koerner <bk@simonwunderlich.de>

Acked-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>

