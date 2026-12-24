Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73340606A31F
	for <ath11k@archiver.kernel.org>; Thu, 24 Dec 2026 10:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2CTb9yik;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wl3tuf92
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5T/0wphzgWWiTw48Rk7KHH/uZ2At/x+HvOfN2qgbfUg=; b=2CTb9yikmJkptTupUB6v0LWkm4
	/rMCqfRQ1cEiOODm1VoMeVHsbvpJB1H+sWrJdvU12XotdZWJvoEd1fMFF5o4WLk5fMNepwHD/xa1C
	BYOOKavn8g/DOcI43i64aBaRn0FALo1xyiwYdnaqLjnitIZTF7KOrI/2onvm0/tmTk04pUcAOvvjO
	KNjaYrI3rhTV3YDXd2BTfCm/SgxUaopYFUGcnmxK5sNSFkzSxD0PyS22kRlH8oiv0YnNHID9jPZnX
	sBhCd6RfFsckOYJL+z6jVTIymYAQQ2CHzJ0z28herzvQrGS24LQb+chgZ7Qu4rliTE/G/ATbnX5wm
	bbS0frWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgg6o-0000000Eu0E-0bCS;
	Thu, 24 Dec 2026 10:31:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgg6m-0000000Etzq-13Dc
	for ath11k@lists.infradead.org;
	Thu, 24 Dec 2026 10:31:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 64BD260BFB;
	Thu, 24 Dec 2026 10:31:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CAD21F000DA;
	Thu, 24 Dec 2026 10:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108299;
	bh=5T/0wphzgWWiTw48Rk7KHH/uZ2At/x+HvOfN2qgbfUg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wl3tuf92lXAIM7j+RdoACWbRhHg2vwDKHwZ4p7zS+PXHnv60E0f7EVeuNsxjiGFlq
	 H9cW0spLRvZGrDvVYGkYfxSXOuBrj6jNu6KGOgizZereterKi3bvA/oOIXudTlnhnK
	 ST98xHWOxxnS/+lkLbmhxn66hRc1ecnIQJ+wIC4l8M+kNEqJJb13SKaucqlUAW2aP7
	 lZUIHq3CppNSk9Q+HlpPse77ZtiqtNQnXSkcuVUDDo/1j90N87FlNBjf8nLhYXIJE7
	 ruNEAWtrtLmmUGVB5Rb+uwfB1wPcjbqks33Vb/k2sDaSXCMOOCX157p4gnyz6VGImM
	 jwD286DL2p4RQ==
Date: Thu, 24 Dec 2026 11:31:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, 
	Johannes Berg <johannes@sipsolutions.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, linux-wireless@vger.kernel.org, devicetree@vger.kernel.org, 
	ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/2] dt-bindings: net: wireless: ath11k:
 describe the nvmem cells
Message-ID: <20261224-mellow-righteous-flamingo-1e7d45@quoll>
References: <20261222212954.1594349-1-julius@bairaktaris.de>
 <20261222212954.1594349-2-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222212954.1594349-2-julius@bairaktaris.de>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:29:53PM +0100, Julius Bairaktaris wrote:
> The calibration data of the AHB radios is in a flash partition on many
> boards. Describe it as an nvmem cell named "calibration", the name that
> qcom,ath10k.yaml uses for the same data.
> 
> ath11k already takes its MAC address from a "mac-address" cell through
> device_get_mac_address(). List that one as well.
> 
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
>  .../bindings/net/wireless/qcom,ath11k.yaml         | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
> index 929a3d60aaefe..35d4c0bc7f922 100644
> --- a/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
> +++ b/Documentation/devicetree/bindings/net/wireless/qcom,ath11k.yaml
> @@ -73,6 +73,20 @@ properties:
>  
>    ieee80211-freq-limit: true
>  
> +  nvmem-cells:
> +    minItems: 1
> +    maxItems: 2
> +    description:
> +      References to nvmem cells for MAC address and/or calibration data.
> +
> +  nvmem-cell-names:
> +    minItems: 1
> +    maxItems: 2
> +    items:
> +      enum:

This should not be flexible, so rather:
minItems: 1
items:
 - const: mac-address
 - const: calibration


Best regards,
Krzysztof


