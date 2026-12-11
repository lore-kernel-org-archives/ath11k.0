Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C6D606A31D
	for <ath11k@archiver.kernel.org>; Fri, 11 Dec 2026 21:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LIytJ2AR;
	dkim=pass (1024-bit key) header.d=narfation.org header.i=@narfation.org header.a=rsa-sha256 header.s=20121 header.b=pJ3/Half
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=seuA2WB6BL19fLnITlXZhAIVPUUKOfjb+zaNfYkdxuI=; b=LIytJ2ARydEfoRZ7REIQCrIX4w
	S8SEXY62NP9FNGu0MaxouOAU4AElbhq5FEUGVjEniFjhg6kNcuJbW+d4OG0Asm9B1kBXUBOf0P/qL
	q6LgkDf4uiABbTmg6miu43VmI67j6P6HFspriSOeMjGc8ybsrciROKGnV6mFT02+SjhjHIxexcKWN
	z/NNkIAHYCk9RtsCBVo4onxyJWfu+Wlm/Sw5q8pyNBLp5pG+Wj9vxKn2PsJvg/t1J/Ief8y8OmYMc
	k63485ovC/kWyv0l9e7FiUYm/+0pPzo9OOj9QMD8tVrn4mCAFJsqBlSdexzDrJXYLgXbJtHXXy/u5
	Gf6A9Hfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7v0-00000001zYZ-3o56;
	Fri, 11 Dec 2026 21:12:42 +0000
Received: from dvalin.narfation.org ([213.160.73.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7uy-00000001zXm-20Iz;
	Fri, 11 Dec 2026 21:12:41 +0000
Received: by dvalin.narfation.org (Postfix) id A3FE32003E;
	Fri, 11 Dec 2026 21:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=narfation.org;
	s=20121; t=1797023557;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=seuA2WB6BL19fLnITlXZhAIVPUUKOfjb+zaNfYkdxuI=;
	b=pJ3/HalfO1fz2dbe9FF6+9aRzn7cea6Ospk//YX/aGQfMQvCcCN7R0jZm/zHv3FxWvJN/n
	C3jK50gLq6a5GDbAnDfbp/7tdDqbaZmdNIkorGugoYE0PAa8G+djUAUZcYIFNGQF/lrf1q
	xqQXv38oeTPZvGrwYEY5aOLU53hDXYE=
From: Sven Eckelmann <sven@narfation.org>
To: Benjamin Koerner <bk@simonwunderlich.de>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Toke =?UTF-8?B?SMO4aWxhbmQtSsO4cmdlbnNlbg==?= <toke@toke.dk>,
 Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 ath10k@lists.infradead.org, ath11k@lists.infradead.org,
 sw@simonwunderlich.de, se@simonwunderlich.de,
 Benjamin Koerner <bk@simonwunderlich.de>
Subject: Re: [PATCH RFC mt76-next v2 1/2] wifi: make ath spectrum capture format
 reusable
Date: Fri, 11 Dec 2026 22:12:28 +0100
Message-ID: <14627869.RDIVbhacDa@sven-desktop>
In-Reply-To: <20261211-spectrum-scan-v2-1-7026ec84466e@simonwunderlich.de>
References: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
 <20261211-spectrum-scan-v2-1-7026ec84466e@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart14167713.dW097sEU6C";
 micalg="pgp-sha512"; protocol="application/pgp-signature"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_131240_686897_C0AE3139 
X-CRM114-Status: GOOD (  16.86  )
X-Spam-Score: -4.4 (----)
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--nextPart14167713.dW097sEU6C
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Sven Eckelmann <sven@narfation.org>
To: Benjamin Koerner <bk@simonwunderlich.de>
Date: Fri, 11 Dec 2026 22:12:28 +0100
Message-ID: <14627869.RDIVbhacDa@sven-desktop>
MIME-Version: 1.0

On Friday, 11 December 2026 13:49:04 CET Benjamin Koerner wrote:
> To be able to reuse the TLV-based spectrum capture format used for the
> spectral scan feature of ath wifi driver family, move definitions to a
> common header file and replace ath-specific naming.

As already mentioned in the reply to Toke's answer mail to the cover
letter:

...
common header file and replace the ath-specific naming with the
following Coccinelle semantic patch:

    @@
    @@
    - struct fft_sample_tlv
    + struct spectrum_capture_tlv

[...]
> diff --git a/drivers/net/wireless/ath/spectral_common.h b/drivers/net/wireless/ath/spectral_common.h
> index fe187c1fbeb0..6b66ecf746df 100644
> --- a/drivers/net/wireless/ath/spectral_common.h
> +++ b/drivers/net/wireless/ath/spectral_common.h
> @@ -14,6 +14,8 @@
>   * OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
>   */
>  
> +#include <net/spectrum.h>
> +
>  #ifndef SPECTRAL_COMMON_H
>  #define SPECTRAL_COMMON_H


 #ifndef SPECTRAL_COMMON_H
 #define SPECTRAL_COMMON_H
+
+#include <net/spectrum.h>

> diff --git a/include/net/spectrum.h b/include/net/spectrum.h
> new file mode 100644
> index 000000000000..0ef47d9aa119
> --- /dev/null
> +++ b/include/net/spectrum.h
> @@ -0,0 +1,24 @@
[...]

> +#include <linux/types.h>
> +
> +/* Spectrum capture format given to userspace via debugfs.
> + *
> + * Please keep the type/length at the front position and change
> + * other fields after adding another sample type
> + *
> + * TODO: this might need rework when switching to nl80211-based
> + * interface.
> + */
> +enum spectrum_capture_type {
> +	ATH_FFT_SAMPLE_HT20 = 1,
> +	ATH_FFT_SAMPLE_HT20_40,
> +	ATH_FFT_SAMPLE_ATH10K,
> +	ATH_FFT_SAMPLE_ATH11K,
> +};
> +
> +struct spectrum_capture_tlv {
> +	u8 type;	/* see spectrum_capture_type */
> +	__be16 length;
> +	/* type dependent data follows */
> +} __packed;

Please use an include guard and the correct includes.

#ifndef __NET_SPECTRUM_H
#define __NET_SPECTRUM_H

#include <linux/compiler_attributes.h>
#include <linux/types.h>

...

#endif /* __NET_SPECTRUM_H */


Regards,
	Sven
--nextPart14167713.dW097sEU6C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS81G/PswftH/OW8cVND3cr0xT1ywUCaxxnPAAKCRBND3cr0xT1
y2w+AP9o4vIXknpBgBno4Y77XazxVRvWr6Uugq5eZnePkRaZQwEAqRMEXH4rnu3h
EJKqyw5pSCTzFc9cYVQVj1xOX4DvRQk=
=NDYI
-----END PGP SIGNATURE-----

--nextPart14167713.dW097sEU6C--




