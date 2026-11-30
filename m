Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058008;
	b=3M5/3Xxdi9VFIs97ny8CzKLrBddJj4QWmlaBAVPfNPn5w9OymKlBXb3bmH9ZaRHyng7q
	 kwTihjlZHnAhE6yZEwTqY3Se6OuCfOBBunoM400d0L9BpLUCYyibk9bYKaJaPk8GFYOik
	 d/xrldHgefdxPMsvwcCmP1e0tW01A74VqVoTFOCEfbPWz4c2fFVpDfiXxg4NKAy0n9SzA
	 F2AtmrKv8EceaByMosO2E3dLgJFBaE2qQS2oKioKCqdyxqdV8hY15f+Ls6umDgtl1F4fi
	 TaRuAFekcuzH+Ob14slFWxtBspcYJGe9nntCux1aQCEuhKAVC6EF+dhX6bkNjouUGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058008;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=BxOfD0cU2AX9pu44qV7Hnki5RHvGZP4t4eCWp5zVTuo=;
	b=eCZxcpoaak6v/yltvjVsYmQmnoutC5Zzl9gD6pzY7WHZJXKSxZGqSG8IAQGw/jXCh8Eo
	 xaW0VHoBDnnO6xlN0Fnec90+rjsrKNu0iieCgZoHlf65cFKu/vnQyjQsRoKI2utDH8GM0
	 pwmeU0vz7BHDduyHdd1EqT87ECyTtYHU7TzkpxoIznBYLhZts+t20VY2W2A64KdpwoHhQ
	 oouBGy6H/c06hG0zpmRyfR5sJsTRP44fbBBCDwBUym3O5OIrPLWFWwKzv40XGPrQYbn6Z
	 6oUL+15UqkZ9yA13XV92PqoOaBMAlrf/4jpgk8uvyQj4nm5G6JAl97FF26tmXbKNYvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSdj7u1S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B23606A325;
	Mon, 30 Nov 2026 17:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSdj7u1S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49D011F0089A;
	Mon, 30 Nov 2026 17:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796058007;
	bh=BxOfD0cU2AX9pu44qV7Hnki5RHvGZP4t4eCWp5zVTuo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QSdj7u1S9Pc2+0KjvenzJbmHmZXK0YaQXjX0IFy4Ks/iiuGaIX2qEI8fssKPCYF/q
	 xynGZmNuB3iFYmGvfxZGUo9MNlHc+oQQsQx/FSy2Bs3/btT5vNli5V/6olIx2GTWBK
	 TiV3XN8uJsJAk4Xu5w/ylF4kIJIMgAYFGbtx77FV6F4vSiWs9W8i9bqJp7SVwjnLJ/
	 BNd6n9zBML6ZAMLPfy3/cl9ux+ack5sNAevzzJhcL2XLfRHD5NDtz4NuoMBNRGHNJu
	 Loi/hV5Y/D3DHESh98qQSJa6H6zqH2ck3LqYbSR4HV43i1l1t3UwfvrGinU2KmctdZ
	 7mST/I5Zdo1fA==
Date: Mon, 30 Nov 2026 16:59:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Leonardo Bras <leo.bras@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Peter Maydell <peter.maydell@linaro.org>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
	kvmarm@lists.linux.dev, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v22 03/16] KVM: arm64: Manage GCS access and registers
 for guests
Message-ID: <08d60b3f-e2d7-4f55-826e-c6bff6d01552@sirena.org.uk>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
 <20261130-arm64-gcs-v22-3-80454edf47ea@kernel.org>
 <aw2pE1a1aIPOD4RY@LeoBrasDK>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4efnste/3EAePJzl"
Content-Disposition: inline
In-Reply-To: <aw2pE1a1aIPOD4RY@LeoBrasDK>
X-Cookie: The Moral Majority is neither.


--4efnste/3EAePJzl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 04:49:24PM +0000, Leonardo Bras wrote:
> On Mon, Nov 30, 2026 at 04:35:44PM +0000, Mark Brown wrote:

> > GCS introduces a number of system registers, on systems with GCS we need
> > to context switch them and expose them to VMMs to allow guests to use
> > GCS, including forwarding of traps for the EL2 registers with nested
> > guests.

> As per [1], feel free to add my R-b.

Thanks, I felt like I'd changed the patch enough to want confirmation
that you were still OK with it.

--4efnste/3EAePJzl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNq44ACgkQJNaLcl1U
h9D9wAf/bnimoLkib/MahQjO9MxHqUku+ia2gNik+WiMK0o+npSX6yYlJ3sV1J0c
Su3+fiGe1Y+6MjqSfCSg61lSzuR1dnttlcsDp2wwB4uxKfhvmdBFiCafOSz450Kx
oiqADiWL4uiHH3XbULecHOMQLxscRdAjxCE83iMdAIaOKaXdwk5jEFevKIwEKqeI
oqqnQ73lJ77xs7lg30WgKunBIUEjDoSc6LCXhLSOR+dgnK9tOJ/IsKKD8yv/l4dE
6yyZ9JTzSaGUYaLphPBuAcbDRCBoboDy1aGpnPwkm84HLbhfROHBC5chxgap/3Q7
7Uc+JyFO9BTJnp0SjvcrLjBJi5FIMg==
=jZ97
-----END PGP SIGNATURE-----

--4efnste/3EAePJzl--
