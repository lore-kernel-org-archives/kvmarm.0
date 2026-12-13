Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192984;
	b=dJFhxZdu++23ceWSCD7iSAoEzeDeTBtjmDdWGTT17hEh/SMwKpLxHQhAEJPgmFYuINd/
	 t50Qji8pL/lHhfXUcnaTGY5YehE51jey6OltwRSWSYurYs7Ib2Eut7McbwXO/pHNU1xN6
	 NUZJP3x2Y2td6dA/RZjqjH3EdIguOoa8kexTgQ+z5fL3FUj428rqng/7m0YVPNeugD6Lw
	 wH9vah8ahEDGxF0j2rUwn+9A48gAMKtgFZg8JisT9fxw5PKxe4ArcmLvm9ltyrGwiEdES
	 HrXl2+8JgQNk6Io5+/XIVoW57MImNzyV4DPELtKH/NsI+3ltVh6xzK9eq2U6GWy+TNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W573m/Qr/od5ZnEPoFcSCmRhV2byaQqU8FClp6RJQ0U=;
	b=Kkv3iEBiB7gk/qvLmZ77B6b4eUlt8NRoj6T18l3qVfwwhH6H2/4YDzUTgqtHnGefx2Bm
	 QRBqw4Ca/s7L+4VoBJZknCN59QXPw3x0dA9My8TAb37JFqriQm2n4f7dB/0LUBup6pwuK
	 3cOtLC2Xw0EApzGds/RC1vSUu0n6ZkA6SULx6Xk1NtWOhxNnUFyx0aqjwSXoJ71vtw/Rk
	 8theaTIjfGCmhlKYRB5QEmQh/Ifp3D+WX81TJdMF5hhaM4NEKtSoolXfsdEKXPlcRuMCv
	 QeXpfFz8X420cIa36sgOh06uZigdrEFeY4QjiwqDOOG4hXuHmv7FqCBcce++0RXfc4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZxITZ6A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C03606A327;
	Sun, 13 Dec 2026 20:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZxITZ6A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1B91F01562;
	Sun, 13 Dec 2026 20:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192984;
	bh=W573m/Qr/od5ZnEPoFcSCmRhV2byaQqU8FClp6RJQ0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MZxITZ6AMWUqX5wLGV8TUNKswJRLECCyY1dAwd8QiE2xz/DuneQXS83FSlVTz9FIb
	 pHba6iEZzj+hIsK6XA1TzW4RoisHxgVxTicBT9SMQ39Gzkw4xv4ISJErt0yTn+AqOK
	 v5AwLGnOjoe17x3W6YodeF+pGgBiG9msmwBk8StW/e3Qt63OtDVoU3nRPxfCEGzfHH
	 nVvtLZSZfWEkb5a77wXvcMeJ+ip0Y8omOlfSRftdbvJD5yuv/zF5neq58Ol+x8dWVv
	 wOD8QT1HMeMRwH7/307bnh6lJ2vwZnBJ6cvqje8wZ24Gm23+WHea5pJiw4sG+XkkKZ
	 wyJIXk47vZ1WQ==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	maz@kernel.org,
	oupton@kernel.org,
	joey.gouly@arm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	anshuman.khandual@arm.com,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: Use symbolic constants for the ccmp NZCV immediates
Date: Sun, 13 Dec 2026 20:15:33 +0000
Message-ID: <179717356342.1224812.15581201049677870613.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127084101.295792-1-fuad.tabba@linux.dev>
References: <20261127084101.295792-1-fuad.tabba@linux.dev>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Fri, 27 Nov 2026 08:41:01 +0000, Fuad Tabba wrote:
> The ccmp instructions in the EL2 setup code, reset_pmuserenr_el0 and
> the hyp vectors give the flags to set when their condition fails as a
> raw NZCV immediate, #4 or #8. Which condition that leaves true for the
> branch that follows has to be worked out from the pseudocode each time.
> 
> Define CCMP_NZCV_EQ and CCMP_NZCV_LT from the PSR bits, named for the
> condition each leaves true, and pass those instead.
> 
> [...]

Applied to arm64 (for-next/insn), thanks!

[1/1] arm64: Use symbolic constants for the ccmp NZCV immediates
      https://git.kernel.org/arm64/c/6e01c589890a

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
